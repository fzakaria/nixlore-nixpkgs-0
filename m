From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disktree: init at 0.10.1
Date: Wed, 30 Sep 2026 02:57:35 +0000
Message-ID: <566832.rc4140391961@nixpkgs.nixlore.dev>
In-Reply-To: <566832.patch.c4878dda49bf@nixpkgs.nixlore.dev>
References: <566832@nixpkgs.nixlore.dev> <566832.patch.c4878dda49bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566832#discussion_r4140391961
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disktree/package.nix b/pkgs/by-name/di/disktree/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  freetype,
> +  libGL,
> +  libxcb,
> +  libxkbcommon,
> +  openssl,
> +  vulkan-loader,
> +  wayland,
> +  git,

Shouldn't it be gitMinimal instead ?
