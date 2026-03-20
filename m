From: "ricardomaps" <ricardomaps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hevel: init at 0-unstable-2026-05-07, neuswc: init at 0-unstable-2026-10-02, neuwld: init at 0-unstable-2026-08-13, nixos/hevel: init
Date: Fri, 20 Mar 2026 17:32:21 +0000
Message-ID: <501543.rc2967067169@nixpkgs.nixlore.dev>
In-Reply-To: <501543.patch.85c6d6ef6e79@nixpkgs.nixlore.dev>
References: <501543@nixpkgs.nixlore.dev> <501543.patch.85c6d6ef6e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501543#discussion_r2967067169
X-GitHub-Login: ricardomaps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hevel/package.nix b/pkgs/by-name/he/hevel/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  neuswc,
> +  neuwld,
> +  nix-update-script,
> +  pixman,
> +  pkg-config,
> +  stdenv,
> +  wayland,
> +  wayland-scanner,

You don't need wayland-scanner to build hevel
