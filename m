From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-visualiser: 4.5.1 -> 5.2.1
Date: Fri, 06 Mar 2026 19:45:29 +0000
Message-ID: <475971.rc2897549288@nixpkgs.nixlore.dev>
In-Reply-To: <475971.patch.3182f86482d7@nixpkgs.nixlore.dev>
References: <475971@nixpkgs.nixlore.dev> <475971.patch.3182f86482d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475971#discussion_r2897549288
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonic-visualiser/package.nix b/pkgs/by-name/so/sonic-visualiser/package.nix
> @@ -29,53 +27,55 @@
> [...]
>    pname = "sonic-visualiser";
> -  version = "4.5.1";
> +  version = "5.2.1";
>  
>    src = fetchurl {
> -    url = "https://code.soundsoftware.ac.uk/attachments/download/2841/sonic-visualiser-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-WauIaCWQs739IwJIorDCNymH//navxsbHUCVAUYl7+k=";
> +    url = "https://github.com/sonic-visualiser/sonic-visualiser/releases/download/sv_v${finalAttrs.version}/sonic-visualiser-${finalAttrs.version}.tar.gz";

If we're switching `src` to GitHub then it's better to use `fetchFromGithub`.
