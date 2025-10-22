From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-niri: init at 1.2.1
Date: Wed, 22 Oct 2025 21:07:50 +0000
Message-ID: <454551.rc2453357090@nixpkgs.nixlore.dev>
In-Reply-To: <454551.rc2453055875@nixpkgs.nixlore.dev>
References: <454551@nixpkgs.nixlore.dev> <454551.rc2453055875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454551#discussion_r2453357090
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ii/iio-niri/package.nix b/pkgs/by-name/ii/iio-niri/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-b05Jy+EKFAUcHR9+SdjHZUcIZG0Ta+ar/qc0GdRlJik=";
> +
> +  PKG_CONFIG_PATH = "${dbus.dev}/lib/pkgconfig";
> +
> +  nativeBuildInputs = [
> +    dbus

no need to respond like that, i get notified on your pushes anyway
