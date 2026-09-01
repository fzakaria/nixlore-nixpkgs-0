From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 01 Sep 2026 01:10:48 +0000
Message-ID: <557896.rc3899841872@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3899841872
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm2nix/swiftpm2nix.sh b/pkgs/development/compilers/swift/by-name/sw/swiftpm2nix/swiftpm2nix.sh

This file cannot be used verbatim with newer version. There are versions hardcoded in it (5 and 6) that won't work with the new toolchain. Not sure if support for v7 is just a matter of expanding the accepted version list with 7 or there's more to it.
