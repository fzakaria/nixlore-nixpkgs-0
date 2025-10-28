From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: 0.13.10 -> 0.20.0
Date: Tue, 28 Oct 2025 14:42:46 +0000
Message-ID: <455630.rc2469853142@nixpkgs.nixlore.dev>
In-Reply-To: <455630.rc2469642178@nixpkgs.nixlore.dev>
References: <455630@nixpkgs.nixlore.dev> <455630.rc2469642178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455630#discussion_r2469853142
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
> @@ -39,12 +46,29 @@ buildPythonPackage rec {
> [...]
> +
> +  optional-dependencies.ble = [ bleak ];
> +  optional-dependencies.extra = [ pillow ];
> +  optional-dependencies.hidapi = [ hidapi ];
> +  optional-dependencies.ethereum = [ web3 ];
> +  optional-dependencies.qt-widgets = [ pyqt5 ];
> +  # optional-dependencies.stellar = [ stellar-sdk ]; # missing in nixpkgs
> +  optional-dependencies.full = [

applied in 82ce2223ea4054847637098d479488a7029279b8
