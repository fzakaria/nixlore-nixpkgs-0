From: "iJustLeyxo" <iJustLeyxo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] digilent: init waveforms and adept
Date: Sat, 29 Aug 2026 19:06:18 +0000
Message-ID: <557780.rc3887411294@nixpkgs.nixlore.dev>
In-Reply-To: <557780.rc3887396875@nixpkgs.nixlore.dev>
References: <557780@nixpkgs.nixlore.dev> <557780.rc3887396875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557780#discussion_r3887411294
X-GitHub-Login: iJustLeyxo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digilent-adept/package.nix b/pkgs/by-name/di/digilent-adept/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  avahi,
> +  libusb1,
> +  openssl,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "digilent-adept";
> +  version = "2.30.1";
> +  __structuredAttrs = true;

Thanks! Does it look ok now?
