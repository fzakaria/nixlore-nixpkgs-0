From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] myman: init at 0.7.0
Date: Mon, 16 Feb 2026 13:56:35 +0000
Message-ID: <490057.rc2812560619@nixpkgs.nixlore.dev>
In-Reply-To: <490057.patch.0b8ac84783e6@nixpkgs.nixlore.dev>
References: <490057@nixpkgs.nixlore.dev> <490057.patch.0b8ac84783e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490057#discussion_r2812560619
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myman/package.nix b/pkgs/by-name/my/myman/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ ncurses ];
> +
> +  configureFlags = [
> +    "--prefix=${placeholder "out"}"
> +    "--with-xterm"
> +    "--with-rxvt"
> +    "--with-kterm"

Adding `--with-ncurses` here by default it tries to use curses.

```suggestion
    "--with-kterm"
    "--with-ncurses"
```
