From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Fri, 23 Oct 2026 14:16:07 +0000
Message-ID: <575192.c6366981250@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6366981250
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, got this error today with [`hardware.openrazer`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/hardware/openrazer.nix) which uses [this package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/openrazer/driver.nix).
>          I looked upstream and couldn't find any sign of a certificate anywhere. 🤔
>          TL;DR I have to choose between updating my flake or being able to use my mouse.
>          Edit: Checking out if I can do something similar to [@iedame](https://github.com/iedame)'s solution, will report back after some tinkering.

Looks like `openrazer` was fixed by https://github.com/NixOS/nixpkgs/pull/576293 so you just need a temporary fix in your config until it reaches unstable.
