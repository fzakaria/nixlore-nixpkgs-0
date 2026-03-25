From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherry-studio: 1.7.9 -> 1.8.4
Date: Wed, 25 Mar 2026 16:45:47 +0000
Message-ID: <500731.rc2989605732@nixpkgs.nixlore.dev>
In-Reply-To: <500731.patch.2ac412186fa8@nixpkgs.nixlore.dev>
References: <500731@nixpkgs.nixlore.dev> <500731.patch.2ac412186fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500731#discussion_r2989605732
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/cherry-studio/package.nix b/pkgs/by-name/ch/cherry-studio/package.nix
> @@ -63,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
>    strictDeps = true;
>  
>    env = {
> -    YARN_ENABLE_SCRIPTS = "false";
> +    npm_config_manage_package_manager_versions = "false";

```suggestion
```
Unnecessary since #503118
