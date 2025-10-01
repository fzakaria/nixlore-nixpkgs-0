From: "Nyxvectar" <Nyxvectar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Wed, 01 Oct 2025 05:00:09 +0000
Message-ID: <431371.rc2393455546@nixpkgs.nixlore.dev>
In-Reply-To: <431371.rc2393427948@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.rc2393427948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2393455546
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,198 @@
> [...]
> +    libxkbcommon
> +    libGLU
> +    libglvnd
> +    udev
> +    libuuid
> +    libappindicator-gtk3
> +    libdbusmenu-gtk3
> +    gtk2-x11

Yes, it could, as these libraries are not bundled with the package, being ignored
