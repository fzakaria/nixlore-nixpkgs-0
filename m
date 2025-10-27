From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onscripter-en: reinit at 2025-06-08
Date: Mon, 27 Oct 2025 16:24:34 +0000
Message-ID: <456025.rc2466305240@nixpkgs.nixlore.dev>
In-Reply-To: <456025.patch.bcd459b09a0b@nixpkgs.nixlore.dev>
References: <456025@nixpkgs.nixlore.dev> <456025.patch.bcd459b09a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456025#discussion_r2466305240
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onscripter-en/package.nix b/pkgs/by-name/on/onscripter-en/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "onscripter-en";
> +  version = "2025-06-08";
> +
> +  src = fetchFromGitHub {
> +    owner = "Galladite27";
> +    repo = "ONScripter-EN";
> +    rev = "25186ae5037b4fc11d6255e952927195388e6bf0";

why not the latest tag (`2025-06-08`)?
