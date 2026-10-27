From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akeyless: init at 1.143.0
Date: Tue, 27 Oct 2026 20:26:41 +0000
Message-ID: <518105.rc4393755915@nixpkgs.nixlore.dev>
In-Reply-To: <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
References: <518105@nixpkgs.nixlore.dev> <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518105#discussion_r4393755915
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akeyless/package.nix b/pkgs/by-name/ak/akeyless/package.nix
> @@ -0,0 +1,68 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  autoPatchelfHook,
> +  installShellFiles,

Needed for the version check, see L55-56.

```suggestion
  installShellFiles,
  versionCheckHook,
```
