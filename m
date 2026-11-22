From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-discovery: init at 0.3.2
Date: Sun, 22 Nov 2026 08:53:48 +0000
Message-ID: <591559.rc4657417895@nixpkgs.nixlore.dev>
In-Reply-To: <591559.rc4657121907@nixpkgs.nixlore.dev>
References: <591559@nixpkgs.nixlore.dev> <591559.rc4657121907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591559#discussion_r4657417895
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-discovery/package.nix b/pkgs/by-name/mc/mcp-discovery/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  env = {
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };
> +
> +  doInstallCheck = true;
> +
> +  # Default cache path falls back to $HOME/.cache

It is. Thanks for the hint.
