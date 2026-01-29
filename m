From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papra: init at 26.2.2, nixos/papra: init
Date: Thu, 29 Jan 2026 21:48:25 +0000
Message-ID: <485134.rc2743696766@nixpkgs.nixlore.dev>
In-Reply-To: <485134.patch.189afacd24af@nixpkgs.nixlore.dev>
References: <485134@nixpkgs.nixlore.dev> <485134.patch.189afacd24af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485134#discussion_r2743696766
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papra/package.nix b/pkgs/by-name/pa/papra/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    makeBinaryWrapper
> +    nodejs
> +    node-gyp
> +    pkg-config
> +    pnpmConfigHook
> +    pnpm
> +    vips
> +    python3

Minor stylistic nitpick: May want to move this up after node-gyp.
