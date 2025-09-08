From: "fbettag" <fbettag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vapor: init at 4.105.0
Date: Mon, 08 Sep 2025 18:16:51 +0000
Message-ID: <440549.rc2330995854@nixpkgs.nixlore.dev>
In-Reply-To: <440549.rc2329466058@nixpkgs.nixlore.dev>
References: <440549@nixpkgs.nixlore.dev> <440549.rc2329466058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440549#discussion_r2330995854
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapor/package.nix b/pkgs/by-name/va/vapor/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "vapor";
> +  version = "4.105.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "vapor";
> +    repo = "vapor";
> +    rev = "7aa836b77626bf07e71d5f50b9ad87cbe439ed81";

because i started this package a while ago and just got to PR'ing it. fixed now too.
