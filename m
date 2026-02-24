From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: Add iplvan support
Date: Tue, 24 Feb 2026 21:06:25 +0000
Message-ID: <493244.c3954729416@nixpkgs.nixlore.dev>
In-Reply-To: <493244@nixpkgs.nixlore.dev>
References: <493244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493244#issuecomment-3954729416
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I normally use the `nixosTests` attribute set to build tests, like this:
```shell
nix-build -A nixosTests.networking.networkd.ipvlan
nix-build -A nixosTests.networking.scripted.ipvlan
```
but it should be equivalent to your command.
