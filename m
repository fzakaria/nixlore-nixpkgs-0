From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri-taskbar: init at 0.4.0+niri.25.11
Date: Mon, 08 Dec 2025 00:25:28 +0000
Message-ID: <465614.rc2596738254@nixpkgs.nixlore.dev>
In-Reply-To: <465614.patch.603994374b2d@nixpkgs.nixlore.dev>
References: <465614@nixpkgs.nixlore.dev> <465614.patch.603994374b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465614#discussion_r2596738254
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri-taskbar/package.nix b/pkgs/by-name/ni/niri-taskbar/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "niri-taskbar";
> +    rev = "v${version}";
> +    hash = "sha256-Gbzh4OTkvtP9F/bfDUyA14NH2DMDdr3i6oFoFwinEAg=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };

The upstream source includes the lock file already, why is this needed?
