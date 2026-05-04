From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.opensnitch-ebpf: fix build with kernel >= 6.19
Date: Mon, 04 May 2026 17:00:57 +0000
Message-ID: <514928.r4221880795@nixpkgs.nixlore.dev>
In-Reply-To: <514928@nixpkgs.nixlore.dev>
References: <514928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514928#pullrequestreview-4221880795
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
ebpf_prog build env:
ARCH           = x86
KERNEL_VER     = 7.0.2
KERNEL_DIR     = /nix/store/arjlifi3bj1pn6s5j3dl1xlis263cc4j-linux-7.0.2-dev/lib/modules/7.0.2/source
KERNEL_HEADERS = /nix/store/arjlifi3bj1pn6s5j3dl1xlis263cc4j-linux-7.0.2-dev/lib/modules/7.0.2/build
KERNEL_ARCH    = x86_64
EXTRA_FLAGS    = -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=3 -fcf-protection=full -Wno-microsoft-anon-tag -fms-extensions
```
Builds, and i ran the nixos VM test with it, looks fine. Thank you, definitely good to have this before 26.05!

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
