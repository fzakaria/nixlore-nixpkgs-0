From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: enable pie
Date: Fri, 29 Aug 2025 11:46:09 +0000
Message-ID: <437366.c3236760546@nixpkgs.nixlore.dev>
In-Reply-To: <437366@nixpkgs.nixlore.dev>
References: <437366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437366#issuecomment-3236760546
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `Scrt1.o` is likely missing from `/nix/store/bi8iih6p9ndbrr78vhx0hzpr6sq4nhl5-bootstrap-stage0-glibc-bootstrapFiles`. Poked ma27 and if that doesn't pan out we can always disable pie for python3Minimal on aarch64-linux.
