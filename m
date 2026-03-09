From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xvfb: convert build to meson
Date: Mon, 09 Mar 2026 18:32:47 +0000
Message-ID: <491422.rc2907228692@nixpkgs.nixlore.dev>
In-Reply-To: <491422.rc2818582989@nixpkgs.nixlore.dev>
References: <491422@nixpkgs.nixlore.dev> <491422.rc2818582989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491422#discussion_r2907228692
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xv/xvfb/package.nix b/pkgs/by-name/xv/xvfb/package.nix
> @@ -60,20 +71,30 @@ stdenv.mkDerivation (finalAttrs: {
>      libxcb-keysyms
>      libxcb-render-util
>      libxcb-wm
> +    udev

thanks, I disabled udev
