From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: fix eval on unsupported systems
Date: Thu, 23 Jul 2026 14:46:22 +0000
Message-ID: <544707.rc3639033624@nixpkgs.nixlore.dev>
In-Reply-To: <544707.patch.23333b36b2a9@nixpkgs.nixlore.dev>
References: <544707@nixpkgs.nixlore.dev> <544707.patch.23333b36b2a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544707#discussion_r3639033624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coder/package.nix b/pkgs/by-name/co/coder/package.nix
> @@ -96,6 +96,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      description = "Provision remote development environments via Terraform";
>      homepage = "https://coder.com";
>      license = lib.licenses.agpl3Only;
> +    platforms = [

Can we use lib.attrNames from channels or so?
