From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: add support for loading deviceTree
Date: Tue, 07 Oct 2025 00:13:42 +0000
Message-ID: <446563.c3374704635@nixpkgs.nixlore.dev>
In-Reply-To: <446563@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563#issuecomment-3374704635
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One high level question: how does this PR relate to https://github.com/NixOS/nixpkgs/pull/439700 and https://github.com/NixOS/nixpkgs/pull/403746?

https://github.com/NixOS/nixpkgs/pull/439700 and https://github.com/NixOS/nixpkgs/pull/446563 are independant implemention of device-tree support for grub. Just make sure we use the same option boot.loader.loadDeviceTree.

 https://github.com/NixOS/nixpkgs/pull/403746 will be closed and reimplemented after https://github.com/NixOS/nixpkgs/pull/446563. kernel maintainers do not agree on keeping extra *.dtsi files. Debian also does not keep *.dtsi files in their kbuild package. So i will seek other ways (e.g. using pkgs.srcOnly).
