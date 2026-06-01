From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-26.05] various: migrate to by-name
Date: Mon, 01 Jun 2026 11:28:17 +0000
Message-ID: <526371.rc3333745704@nixpkgs.nixlore.dev>
In-Reply-To: <526371.rc3333395630@nixpkgs.nixlore.dev>
References: <526371@nixpkgs.nixlore.dev> <526371.rc3333395630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526371#discussion_r3333745704
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antimicrox/package.nix b/pkgs/by-name/an/antimicrox/package.nix
> @@ -12,14 +12,14 @@
> [...]
>    version = "3.5.1";
>  
>    src = fetchFromGitHub {
>      owner = "AntiMicroX";
> -    repo = pname;
> -    rev = version;
> +    repo = "antimicrox";
> +    rev = finalAttrs.version;

This is a backport PR so I don't think we need to do it.
