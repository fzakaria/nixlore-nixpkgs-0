From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webfontkitgenerator: 1.2.0 -> 1.3.0
Date: Sun, 27 Jul 2025 09:19:28 +0000
Message-ID: <428595.rc2233880479@nixpkgs.nixlore.dev>
In-Reply-To: <428595.patch.6734b696a580@nixpkgs.nixlore.dev>
References: <428595@nixpkgs.nixlore.dev> <428595.patch.6734b696a580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428595#discussion_r2233880479
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webfontkitgenerator/package.nix b/pkgs/by-name/we/webfontkitgenerator/package.nix
> @@ -22,13 +22,13 @@
> [...]
>    pname = "webfont-kit-generator";
> -  version = "1.2.0";
> +  version = "1.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "rafaelmardojai";
>      repo = "webfont-kit-generator";
>      rev = finalAttrs.version;

Not blocking, but this can use `tag = finalAttrs.version` instead
