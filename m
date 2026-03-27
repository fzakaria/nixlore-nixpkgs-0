From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-array: init at 0.9.6
Date: Fri, 27 Mar 2026 18:32:38 +0000
Message-ID: <483067.rc3002574699@nixpkgs.nixlore.dev>
In-Reply-To: <483067.patch.835922a4fb35@nixpkgs.nixlore.dev>
References: <483067@nixpkgs.nixlore.dev> <483067.patch.835922a4fb35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483067#discussion_r3002574699
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-array/package.nix b/pkgs/by-name/fc/fcitx5-array/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +    fmt
> +    gettext
> +    sqlite

`fmt` and `sqlite` should be in `buildInputs`. You can use `strictDeps = true;` to catch issues like these.
