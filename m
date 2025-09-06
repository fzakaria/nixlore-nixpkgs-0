From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Sat, 06 Sep 2025 17:08:53 +0000
Message-ID: <440684.rc2327952784@nixpkgs.nixlore.dev>
In-Reply-To: <440684.patch.e4a2bc9fa778@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev> <440684.patch.e4a2bc9fa778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#discussion_r2327952784
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ostui/package.nix b/pkgs/by-name/os/ostui/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    mpv
> +    ncurses

ncurses doesn't seem to be necessary anymore: compilation completes without it, and the [AUR recipe](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=ostui) doesn't include ncurses, nor does the [Alpine recipe](https://gitlab.alpinelinux.org/alpine/aports/-/blob/58c821513de977762fb71a2f5df5e270c03a58e8/testing/ostui/APKBUILD#L10). can't test the runtime without a subsonic server tho
