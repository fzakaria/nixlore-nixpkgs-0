From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebase-memory-mcp: 0.11.0 -> 0.12.0
Date: Sat, 17 Oct 2026 12:16:08 +0000
Message-ID: <574836.rc4302625942@nixpkgs.nixlore.dev>
In-Reply-To: <574836.rc4301989125@nixpkgs.nixlore.dev>
References: <574836@nixpkgs.nixlore.dev> <574836.rc4301989125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574836#discussion_r4302625942
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codebase-memory-mcp/package.nix b/pkgs/by-name/co/codebase-memory-mcp/package.nix

Looking at other packages, they seem to explicitly set `broken = stdenv.hostPlatform.isMusl`. Should we do that (will this really not compile with `musl`?) or is it better to `filter` the platforms & exclude `isMusl` ones?
