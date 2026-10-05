From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt300: init at 3.0.2-0
Date: Mon, 05 Oct 2026 21:03:11 +0000
Message-ID: <570293.rc4188775092@nixpkgs.nixlore.dev>
In-Reply-To: <570293.patch.ee10d6c4227c@nixpkgs.nixlore.dev>
References: <570293@nixpkgs.nixlore.dev> <570293.patch.ee10d6c4227c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570293#discussion_r4188775092
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt300/package.nix b/pkgs/by-name/cu/cups-brother-dcpt300/package.nix
> @@ -0,0 +1,240 @@
> [...]
> +
> +    substituteInPlace cupswrapper/brother_lpdwrapper_dcpt300 \
> +      --replace "/opt/brother" "$out/opt/brother" \
> +      --replace "psnup" "${ghostscript}/bin/psnup"
> +
> +    substituteInPlace ../lpr-extracted/opt/brother/Printers/dcpt300/lpd/psconvertij2 \
> +      --replace "/opt/brother" "$out/opt/brother"
> +

too many blank lines
