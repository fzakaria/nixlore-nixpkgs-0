From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fire: disable testFireAsyncio for Python 3.14
Date: Wed, 14 Jan 2026 20:51:01 +0000
Message-ID: <480040.c3751664564@nixpkgs.nixlore.dev>
In-Reply-To: <480040@nixpkgs.nixlore.dev>
References: <480040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480040#issuecomment-3751664564
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec
I'm not sure `nitrokey-fido2-firmware-2.4.1` is a simple gcc flag issue

This specific build failure comes from `2da1bf359da4 gcc-arm-embedded: 14.3.rel1 -> 15.2.rel1` #479254 (via `git bisect`)
But I'm also getting another (different) build failure before this commit (cf [hydra](https://hydra.nixos.org/job/nixos/unstable/nixpkgs.nitrokey-fido2-firmware.x86_64-linux/all))

If you've got an idea to fix this package, please make a PR
