From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Thu, 30 Apr 2026 04:54:54 +0000
Message-ID: <511900.c4349799884@nixpkgs.nixlore.dev>
In-Reply-To: <511900@nixpkgs.nixlore.dev>
References: <511900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511900#issuecomment-4349799884
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

P70 `Xeon E3-1505M` (8 core), 64GB:
```
$ nix run -- github:nixos/nixpkgs/nixpkgs-unstable#deno --version
deno 2.7.13 (stable, release, x86_64-unknown-linux-gnu)
v8 14.7.173.20-rusty
typescript 5.9.2
```
I guess the 32GB T14s made it to the end because it was limited to 4 cores (to prevent thermal shutdown) and otherwise not in use.

My 32GB LattePanda Sigma `Core i5-1340P` (16 'core') desktop crashed on me with: `sway.scope: Failed with result 'oom-kill'`

So it seems deno `2.7.13` and friends are building fine, just have significant memory requirements.
