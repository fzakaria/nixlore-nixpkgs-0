From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umbriel, xdg-desktop-portal-umbriel, nixos/umbriel: init
Date: Sat, 22 Aug 2026 00:44:26 +0000
Message-ID: <555208.rc3834603944@nixpkgs.nixlore.dev>
In-Reply-To: <555208.patch.1a74b5d09a12@nixpkgs.nixlore.dev>
References: <555208@nixpkgs.nixlore.dev> <555208.patch.1a74b5d09a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555208#discussion_r3834603944
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  mesonBuildType = "release";
> +
> +  meta = {
> +    homepage = "https://github.com/noctalia-dev/xdg-desktop-portal-umbriel";
> +    description = "xdg-desktop-portal backend for the Umbriel compositor";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    mainProgram = "xdg-desktop-portal-umbriel";

output has no `bin` so this does nothing (only `libexec`), i think `mainProgram` can just be dropped
