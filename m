From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebase-memory-mcp: 0.11.0 -> 0.12.0
Date: Sat, 17 Oct 2026 08:04:38 +0000
Message-ID: <574836.rc4301989125@nixpkgs.nixlore.dev>
In-Reply-To: <574836.patch.af5ba05b4723@nixpkgs.nixlore.dev>
References: <574836@nixpkgs.nixlore.dev> <574836.patch.af5ba05b4723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574836#discussion_r4301989125
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codebase-memory-mcp/package.nix b/pkgs/by-name/co/codebase-memory-mcp/package.nix

Not true anymore since it include `musl` while the new binaries are `glibc`-linked.
