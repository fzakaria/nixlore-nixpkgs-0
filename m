From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebase-memory-mcp: 0.11.0 -> 0.12.0
Date: Sat, 17 Oct 2026 10:42:00 +0000
Message-ID: <574836.rc4302386086@nixpkgs.nixlore.dev>
In-Reply-To: <574836.rc4301989125@nixpkgs.nixlore.dev>
References: <574836@nixpkgs.nixlore.dev> <574836.rc4301989125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574836#discussion_r4302386086
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codebase-memory-mcp/package.nix b/pkgs/by-name/co/codebase-memory-mcp/package.nix

I don't see `musl` in the linked binary, only `glibc`.

I've been using this on both Linux and Darwin, why would it no longer work?
