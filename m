From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: fix changelog
Date: Sat, 13 Sep 2025 16:16:50 +0000
Message-ID: <442656.c3288588118@nixpkgs.nixlore.dev>
In-Reply-To: <442656@nixpkgs.nixlore.dev>
References: <442656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442656#issuecomment-3288588118
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> :p legacyPackages.aarch64-linux.zstd.meta.changelog
https://github.com/facebook/zstd/blob/v25.11.20250913.4e5b9ce/CHANGELOG

nix-repl> :lf .
warning: Git tree '/Users/ihrachyshka/src/nixpkgs' is dirty
Added 18 variables.

nix-repl> :p legacyPackages.aarch64-linux.zstd.meta.changelog
https://github.com/facebook/zstd/blob/v1.5.7/CHANGELOG
```
