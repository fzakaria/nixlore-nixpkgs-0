From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Fri, 15 May 2026 16:07:58 +0000
Message-ID: <474696.rc3249461518@nixpkgs.nixlore.dev>
In-Reply-To: <474696.r4299591472@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.r4299591472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r3249461518
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4-qt/package.nix b/pkgs/by-name/sh/shadps4-qt/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  fmt,
> +  sdl3,
> +  toml11,
> +
> +  shadps4,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "shadps4-qt";

Can we rename it to `shadps4-qtlauncher` to match upstream repo name?
