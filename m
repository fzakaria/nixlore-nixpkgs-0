From: "dhofer" <dhofer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.tinycc-{mes,musl*}: Fix broken fetches
Date: Wed, 21 Oct 2026 06:59:06 +0000
Message-ID: <576526.r5596015985@nixpkgs.nixlore.dev>
In-Reply-To: <576526@nixpkgs.nixlore.dev>
References: <576526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576526#pullrequestreview-5596015985
X-GitHub-Login: dhofer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gcc patch is not blocked by Anubis, it's a hash mismatch.
`sha256-Cn7rvg1FI7H/26GzSe4pv5VW/gvwbwGqivAqEeawkwk=` is the hash of the same patch fetched with `fetchpatch` instead of `fetchurl` in gcc-ng
https://github.com/NixOS/nixpkgs/blob/c3285bf8e1e3ec8ac7357a62be70426ea9b52437/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix#L201-L205
