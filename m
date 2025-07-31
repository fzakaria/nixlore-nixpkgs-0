From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: allow more things to be disabled
Date: Thu, 31 Jul 2025 18:56:18 +0000
Message-ID: <429695.rc2246158129@nixpkgs.nixlore.dev>
In-Reply-To: <429695.rc2244722927@nixpkgs.nixlore.dev>
References: <429695@nixpkgs.nixlore.dev> <429695.rc2244722927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429695#discussion_r2246158129
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -8,41 +8,39 @@
> [...]
> +    pkgs.gnutar
> +    pkgs.gzip
> +    pkgs.xz
> +    pkgs.less
> +    pkgs.libcap
> +    pkgs.ncurses
> +    pkgs.netcat
> +    config.programs.ssh.package

Added it to corePackages from the ssh module.
