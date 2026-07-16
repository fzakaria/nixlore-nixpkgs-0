From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydemumble: 0.0.1 -> 0.1.2
Date: Thu, 16 Jul 2026 12:51:51 +0000
Message-ID: <542322.c4992075085@nixpkgs.nixlore.dev>
In-Reply-To: <542322@nixpkgs.nixlore.dev>
References: <542322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542322#issuecomment-4992075085
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

angr has been [broken](https://hydra.nixos.org/build/322176464) since https://github.com/NixOS/nixpkgs/commit/3ae6756621c7999ae5de2fed18ab164d39ad19a2 in february

I took a minor crack at it, but it requires setuptools-rust, cargoSetupHook, fetchCargoVendor, and a bunch of new fixed-version deps.

cc @fabaff
