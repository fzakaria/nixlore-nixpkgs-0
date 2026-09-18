From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zcode: init at 3.10.1
Date: Fri, 18 Sep 2026 04:20:22 +0000
Message-ID: <557501.rc4043772892@nixpkgs.nixlore.dev>
In-Reply-To: <557501.patch.ce0fadd31bee@nixpkgs.nixlore.dev>
References: <557501@nixpkgs.nixlore.dev> <557501.patch.ce0fadd31bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557501#discussion_r4043772892
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zc/zcode/package.nix b/pkgs/by-name/zc/zcode/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +  systemd,
> +  util-linux,
> +  vulkan-loader,
> +  writableTmpDirAsHomeHook,
> +  xdg-utils,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

Do we need a C compiler?  If not, use `stdenvNoCC`.
