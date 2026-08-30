From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.angie
Date: Sun, 30 Aug 2026 01:03:31 +0000
Message-ID: <557745.c5465893936@nixpkgs.nixlore.dev>
In-Reply-To: <557745@nixpkgs.nixlore.dev>
References: <557745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557745#issuecomment-5465893936
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin Two implementations of the fix are ready and both build pkgsStatic.angie:
- applyCrossPatches opt-out in nginx/generic.nix (touches the shared derivation)
- angie-only overrideAttrs that strips the four OpenWrt patches (generic.nix untouched)

Do you have a preference?
