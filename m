From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedpl: init at 2022.11.1
Date: Tue, 28 Apr 2026 17:42:02 +0000
Message-ID: <513438.rc3156117078@nixpkgs.nixlore.dev>
In-Reply-To: <513438.rc3143150642@nixpkgs.nixlore.dev>
References: <513438@nixpkgs.nixlore.dev> <513438.rc3143150642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513438#discussion_r3156117078
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedpl/package.nix b/pkgs/by-name/on/onedpl/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  lib,
> +  intel-llvm,
> +  fetchFromGitHub,
> +  cmake,
> +  onetbb,
> +  nix-update-script,
> +}:
> +intel-llvm.stdenv.mkDerivation (finalAttrs: {

Merged, can be changed to this now:

```suggestion
intelLlvmStdenv.mkDerivation (finalAttrs: {
```
