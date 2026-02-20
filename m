From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: zlib: switch to CMake
Date: Fri, 20 Feb 2026 20:42:39 +0000
Message-ID: <491862.c3937070795@nixpkgs.nixlore.dev>
In-Reply-To: <491862@nixpkgs.nixlore.dev>
References: <491862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491862#issuecomment-3937070795
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With nix3 you can use [why-depends](https://nix.dev/manual/nix/2.28/command-ref/new-cli/nix3-why-depends.html):

```shell
nix why-depends --derivation nixpkgs#cmakeMinimal nixpkgs#zlib
```

It seems like zlib is used in darwin stdenv so I'm a bit pessimistic about fixing that since I don't know much about it.
