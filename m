From: "Mx2uller" <Mx2uller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sview: 26_02 -> 26_07
Date: Sat, 18 Jul 2026 14:05:07 +0000
Message-ID: <542664.rc3608499215@nixpkgs.nixlore.dev>
In-Reply-To: <542664.rc3608483251@nixpkgs.nixlore.dev>
References: <542664@nixpkgs.nixlore.dev> <542664.rc3608483251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542664#discussion_r3608499215
X-GitHub-Login: Mx2uller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
> @@ -24,13 +24,13 @@
> [...]
> +  version = "26.07";
>  
>    src = fetchFromGitHub {
>      owner = "gkv311";
>      repo = "sview";
> -    tag = version;
> -    hash = "sha256-UIA8bDGYVN8Zw23PkKprYrvcMubHzoquaSArLShu+aw=";
> +    tag = lib.replaceStrings ["."] ["_"] version;

Thanks for help.
