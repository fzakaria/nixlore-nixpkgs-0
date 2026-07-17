From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paho-mqtt: use upstream patch for generating SSL certs
Date: Fri, 17 Jul 2026 14:52:04 +0000
Message-ID: <542657.c5004506126@nixpkgs.nixlore.dev>
In-Reply-To: <542657@nixpkgs.nixlore.dev>
References: <542657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542657#issuecomment-5004506126
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix build github:dotlambda/nixpkgs/python3Packages.paho-mqtt#python3Packages.paho-mqtt` Built first try, but the issue is flaky so idk, maybe I was lucky.

Worked for me too
```console
$ nix-shell -p python3Packages.paho-mqtt --pure -I nixpkgs=https://github.com/NixOS/nixpkgs/tarball/452ed3af6f7af98b414a55e12f79926a2fc78e38
these 2 paths will be fetched (0.17 MiB download, 1.17 MiB unpacked):
  /nix/store/rxhpbn0l7mkggidv4wp8v9zmgkfg8nvl-python3.14-paho-mqtt-2.1.0
  /nix/store/sg7xjcivmh51ckjdr7bjik3lghd8kjax-stdenv-linux
copying path '/nix/store/rxhpbn0l7mkggidv4wp8v9zmgkfg8nvl-python3.14-paho-mqtt-2.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sg7xjcivmh51ckjdr7bjik3lghd8kjax-stdenv-linux' from 'https://cache.nixos.org'...
```
