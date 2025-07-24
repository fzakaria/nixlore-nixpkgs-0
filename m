From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariokart64recomp: init at 0.9.1-unstable-2025-10-02
Date: Thu, 24 Jul 2025 00:56:02 +0000
Message-ID: <427596.rc2227048375@nixpkgs.nixlore.dev>
In-Reply-To: <427596.rc2224470729@nixpkgs.nixlore.dev>
References: <427596@nixpkgs.nixlore.dev> <427596.rc2224470729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427596#discussion_r2227048375
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mariokart64recomp/package.nix b/pkgs/by-name/ma/mariokart64recomp/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +  '';
> +
> +  # This is needed as MarioKart64Recompiled will segfault when not run from the same
> +  # directory as the binary. It also used to exit when run without X11. Recent rt64
> +  # updates enabled wayland support, but leave the option to disable this on the
> +  # application level if desired.
> +  postFixup = ''
> +    source "${makeWrapper}/nix-support/setup-hook"

From what I remember this was a hack needed to start to build zelda64recomp on aarch64-linux, but that was never finished.
