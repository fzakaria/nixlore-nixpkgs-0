From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openexr_2,ilmbase: drop
Date: Thu, 03 Sep 2026 13:24:20 +0000
Message-ID: <557460.rc3925006835@nixpkgs.nixlore.dev>
In-Reply-To: <557460.rc3912054664@nixpkgs.nixlore.dev>
References: <557460@nixpkgs.nixlore.dev> <557460.rc3912054664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557460#discussion_r3925006835
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dj/djv/package.nix b/pkgs/by-name/dj/djv/package.nix
> @@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
>      nativefiledialog-extended
>      nlohmann_json
>      opencolorio
> -    openexr_2
> +    openexr

oh, interesting! i let the changelog lie to me by talking about an openexr upgrade. but from reading the cmake, it looks like the dependencies are only needed for `tlrender`, which we package separately and with its own dependency list. applied, thanks!
