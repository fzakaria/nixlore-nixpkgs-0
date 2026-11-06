From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-common: 4.1.1 -> 4.1.2
Date: Fri, 06 Nov 2026 12:11:46 +0000
Message-ID: <582981.c6684519564@nixpkgs.nixlore.dev>
In-Reply-To: <582981@nixpkgs.nixlore.dev>
References: <582981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582981#issuecomment-6684519564
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216  Weird, the review says `python314Packages.devpi-server` fails to build on `x86_64-linux`, yet it builds just fine for me:

```
[confus@conix] ~/devel/nixpkgs [ auto-update/python3Packages.devpi-common][⏱ 4m42s]
$ git rev-parse --verify HEAD
7152c961059347818e542bb245bd36ca0df6948e

[confus@conix] ~/devel/nixpkgs [ auto-update/python3Packages.devpi-common][?]
$ nix build './#python314Packages.devpi-server' --no-link --print-out-paths
/nix/store/1z8vqgdzy6wzjlfyy5j9w7h6sfr9wvyg-python3.14-devpi-server-6.20.3
[elapsed 282.280s (CPU 10.6%)] nix build './#python314Packages.devpi-server' --no-link --print-out-paths

[confus@conix] ~/devel/nixpkgs [ auto-update/python3Packages.devpi-common][?][⏱ 4m32s]
$ nix build './#python313Packages.devpi-server' --no-link --print-out-paths 
/nix/store/65692cf24znd5qi92lzwzja3a00a4rw4-python3.13-devpi-server-6.20.3
```
