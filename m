From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: move NIX_LDFLAGS into env for structuredAttrs (t-z)
Date: Sun, 08 Feb 2026 21:29:08 +0000
Message-ID: <486082.c3868336036@nixpkgs.nixlore.dev>
In-Reply-To: <486082@nixpkgs.nixlore.dev>
References: <486082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486082#issuecomment-3868336036
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I `nix-diff`-ed a somewhat random package: `cinnamon` before and on this PR. It's rebuild is caused by changes to `tevent` which rebuilds `samba`, `gvfs` and this sounds like a somewhat core dependency. After `nixpkgs-review rev HEAD`, I got 4 skipped and 19 built packages.
