From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sointu: init at 0.4.1-unstable-2025-08-13
Date: Thu, 21 Aug 2025 06:55:09 +0000
Message-ID: <433507.rc2290038298@nixpkgs.nixlore.dev>
In-Reply-To: <433507.patch.b976804e14c6@nixpkgs.nixlore.dev>
References: <433507@nixpkgs.nixlore.dev> <433507.patch.b976804e14c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433507#discussion_r2290038298
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sointu/package.nix b/pkgs/by-name/so/sointu/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  libGL,
> +  libxkbcommon,
> +  vulkan-headers,
> +  wayland,
> +  xorg,
> +}:
> +
> +buildGo123Module {

Please don't pin the Go builder if not absolutely necessary, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/README.md. Undone in https://github.com/NixOS/nixpkgs/pull/433348/commits/9600cdcfb5f461fb6336b8d5e26044c5bdaf583d.
