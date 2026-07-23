From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: fix eval on unsupported systems
Date: Thu, 23 Jul 2026 14:55:43 +0000
Message-ID: <544707.rc3639102661@nixpkgs.nixlore.dev>
In-Reply-To: <544707.rc3639033624@nixpkgs.nixlore.dev>
References: <544707@nixpkgs.nixlore.dev> <544707.rc3639033624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544707#discussion_r3639102661
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coder/package.nix b/pkgs/by-name/co/coder/package.nix
> @@ -96,6 +96,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      description = "Provision remote development environments via Terraform";
>      homepage = "https://coder.com";
>      license = lib.licenses.agpl3Only;
> +    platforms = [

Hi,

Im go try that, im just finish work on other PR.

Best Regards
