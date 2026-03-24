From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zyouz: init at 0.2.0
Date: Tue, 24 Mar 2026 22:41:57 +0000
Message-ID: <500262.rc2984737699@nixpkgs.nixlore.dev>
In-Reply-To: <500262.patch.823dd68025de@nixpkgs.nixlore.dev>
References: <500262@nixpkgs.nixlore.dev> <500262.patch.823dd68025de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500262#discussion_r2984737699
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zy/zyouz/package.nix b/pkgs/by-name/zy/zyouz/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  zig,
> +  nix-update-script,

```suggestion
  versionCheckHook,
  nix-update-script,
```
