From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aks-mcp-server: init at v0.0.08
Date: Mon, 22 Sep 2025 02:45:04 +0000
Message-ID: <443662.rc2366591814@nixpkgs.nixlore.dev>
In-Reply-To: <443662.patch.22b0bb2e4cf5@nixpkgs.nixlore.dev>
References: <443662@nixpkgs.nixlore.dev> <443662.patch.22b0bb2e4cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443662#discussion_r2366591814
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

This commit (82b819d26f1237fb59dd09faefb4b597bc2ddbea) needs to go BEFORE the commit that adds the package (currently ec9828d1ef66e19e723c725b12c8297acc859448)
