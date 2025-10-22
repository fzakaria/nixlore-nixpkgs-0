From: "Zhaith-Izaliel" <Zhaith-Izaliel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-niri: init at 1.2.1
Date: Wed, 22 Oct 2025 20:21:08 +0000
Message-ID: <454551.rc2453260288@nixpkgs.nixlore.dev>
In-Reply-To: <454551.rc2453044776@nixpkgs.nixlore.dev>
References: <454551@nixpkgs.nixlore.dev> <454551.rc2453044776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454551#discussion_r2453260288
X-GitHub-Login: Zhaith-Izaliel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ii/iio-niri/package.nix b/pkgs/by-name/ii/iio-niri/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "iio-niri";
> +  version = "1.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Zhaith-Izaliel";
> +    repo = "iio-niri";
> +    rev = "v${version}";

Fixed in [3fbc67c](https://github.com/NixOS/nixpkgs/pull/454551/commits/3fbc67c715303e209fff85e52c0ecce9c94f781e)
