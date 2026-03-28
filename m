From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chains: init at 1.6.3
Date: Sat, 28 Mar 2026 00:04:43 +0000
Message-ID: <503561.rc3003730763@nixpkgs.nixlore.dev>
In-Reply-To: <503561.rc2998609911@nixpkgs.nixlore.dev>
References: <503561@nixpkgs.nixlore.dev> <503561.rc2998609911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503561#discussion_r3003730763
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/lua-https/default.nix b/pkgs/development/lua-modules/lua-https/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = "lua-https";
> +    rev = "e1b77046dd3cf1a9f61ddeb63cb39d47c844c089";
> +    hash = "sha256-NQVB5ncw2bYJEHPQtBXqCdwp6FdQ4SJ/x97fasE5z0A=";
> +  };
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [ cmake ];

I would consider it a new practice using `cmakeMinimal` as possible. Before adopting it in this PR, I would like it to first be discussed in an issue or a treewide PR for changing `cmake` to `cmakeMinimal`.
