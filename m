From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Sat, 06 Sep 2025 17:10:48 +0000
Message-ID: <440684.rc2327956411@nixpkgs.nixlore.dev>
In-Reply-To: <440684.rc2327952784@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev> <440684.rc2327952784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#discussion_r2327956411
X-GitHub-Login: M0streng0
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

I'll then remove ncurses from the buildInputs. I've tested the package with my Navidrome server (subsonic based) and there is no issues connecting to it.
