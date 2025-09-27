From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Sat, 27 Sep 2025 20:56:11 +0000
Message-ID: <446211.rc2384328080@nixpkgs.nixlore.dev>
In-Reply-To: <446211.patch.44a381cc22f0@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.patch.44a381cc22f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2384328080
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingplus/package.nix b/pkgs/by-name/tu/turingplus/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    make INCLUDE_DIR=${bootstrap}/include TPC=${bootstrap}/bin/tpc
> +  '';
> +
> +  checkPhase = ''
> +    cd test

missing pre/post hooks
