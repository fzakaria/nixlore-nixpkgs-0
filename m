From: "Tomuus" <Tomuus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request to make Steam x86_64-linux package available to download on aarch64-linux
Date: Tue, 09 Dec 2025 16:11:04 +0000
Message-ID: <469326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469326
X-GitHub-Login: Tomuus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, over a year ago the Asahi Linux team showcased [Steam running on aarch64](https://asahilinux.org/2024/10/aaa-gaming-on-asahi-linux/) on Fedora Asahi remix using FEX and muvm.
I was wondering if you could make it possible to install the x86 Steam package on ARM CPUs, or to make or the programs.steam.enable option working on them, which would let users run Steam in the same way Asahi team has done it.

At the moment both of these things are impossible to do because the config refuses to evaluate with the errors shown below

1. The x86 Steam package fails to evaluate with the error:
   `i686 Linux package set can only be used with the x86 family.`

2. The NixOS option `programs.steam.enable` cannot be used on ARM because it depends on
   `hardware.graphics.enable32Bit`, which is unsupported on aarch64.

I'll appreciate any help on this topic. 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/469326
