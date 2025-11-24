From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Mon, 24 Nov 2025 16:55:29 +0000
Message-ID: <463237.rc2557055102@nixpkgs.nixlore.dev>
In-Reply-To: <463237.rc2543117722@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.rc2543117722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2557055102
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    rev = "0154de9edd0b0a53bb5a8f674ed86a04ed213c17"; # version 0.0.1 commit hash
> +    sha256 = "sha256-X4ktTps48EKjWvzGxrBfShmHpOhKFtt47+LQGrV3cx8=";
> +    fetchSubmodules = true;
> +  };
> +
> +  postUnpack = ''
> +    rm -rf source/libraries/libnbtplusplus
> +    ln -s ${libnbtplusplus} source/libraries/libnbtplusplus

Are you the maintainer of `projtlunacher`? If so, please address the issue in the original project.
