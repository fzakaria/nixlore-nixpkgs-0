From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Fri, 20 Nov 2026 18:27:40 +0000
Message-ID: <589625.rc4646193885@nixpkgs.nixlore.dev>
In-Reply-To: <589625.rc4629213557@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.rc4629213557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4646193885
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/services-udev-rules.nix b/nixos/tests/services-udev-rules.nix
> @@ -0,0 +1,31 @@
> +{ lib, ... }:

No, it tests that `services.udev.rules` actually populates the expected files. It doesn't test anything about udev itself (since it's not looking at udev functionality).
