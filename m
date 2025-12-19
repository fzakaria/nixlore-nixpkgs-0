From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libxc: init at 7.0.0
Date: Fri, 19 Dec 2025 13:54:07 +0000
Message-ID: <471599.rc2635176324@nixpkgs.nixlore.dev>
In-Reply-To: <471599.patch.ed9857820a18@nixpkgs.nixlore.dev>
References: <471599@nixpkgs.nixlore.dev> <471599.patch.ed9857820a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471599#discussion_r2635176324
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libxc/python.nix b/pkgs/by-name/li/libxc/python.nix
> @@ -0,0 +1,37 @@
> [...]
> +    cmake
> +  ];
> +
> +  dependencies = [
> +    numpy
> +  ];
> +
> +  dontUseCmakeConfigure = true;

Do we need to fix cmake even? (see comment above?)
