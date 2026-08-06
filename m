From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Migrate to stestrCheckHook
Date: Thu, 06 Aug 2026 06:49:02 +0000
Message-ID: <549305.rc3726512809@nixpkgs.nixlore.dev>
In-Reply-To: <549305.patch.01a15c141080@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev> <549305.patch.01a15c141080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305#discussion_r3726512809
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashate/package.nix b/pkgs/by-name/ba/bashate/package.nix
> @@ -2,7 +2,6 @@
>    lib,
>    fetchPypi,
>    python3Packages,
> -  versionCheckHook,

Might be missing stestrCheckHook
```diff
-  versionCheckHook,
+  stestrCheckHook,
```
