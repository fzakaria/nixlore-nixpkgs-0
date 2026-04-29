From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Wed, 29 Apr 2026 08:57:28 +0000
Message-ID: <511900.c4342219157@nixpkgs.nixlore.dev>
In-Reply-To: <511900@nixpkgs.nixlore.dev>
References: <511900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511900#issuecomment-4342219157
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So at least in terms of "does it compile" the answer is "yes" for _x86_64-linux_. I cannot confirm the same for _aarch64-linux_ since I don't have the memory to build most of _this_ stuff on that platform.

Building from `master` on my aarch64 T14s:
```
$ nix run -- nixpkgs#deno --version
deno 2.7.13 (stable, release, aarch64-unknown-linux-gnu)
v8 14.7.173.20-rusty
typescript 5.9.2
```
