From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Thu, 19 Nov 2026 13:13:53 +0000
Message-ID: <589625.rc4629213557@nixpkgs.nixlore.dev>
In-Reply-To: <589625.patch.7ac7ee9f0449@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.patch.7ac7ee9f0449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4629213557
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/services-udev-rules.nix b/nixos/tests/services-udev-rules.nix
> @@ -0,0 +1,31 @@
> +{ lib, ... }:

I don't think this test is necessary. It effectively tests whether `pathsToLink` works, as well as if udev works as documented, which should be asserted elsewhere.

So as not to unnecessarily increase test burden, I think we shouldn't add this.
