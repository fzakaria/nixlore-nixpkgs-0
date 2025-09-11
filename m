From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.140.1 -> 1.142.0
Date: Thu, 11 Sep 2025 05:10:24 +0000
Message-ID: <441343.c3277690204@nixpkgs.nixlore.dev>
In-Reply-To: <441343@nixpkgs.nixlore.dev>
References: <441343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441343#issuecomment-3277690204
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anthonyroussel @sternenseemann Immich now depends on vips 8.17. Should I add `vips_8_17` and have only immich use that or add `vips_8_16` and have only haskellPackages.gi-vips use that?
I previously used an override (see c912bb0b4474e3bce6f1bd2979a46ea89ca6ebb1) but that goes against https://github.com/NixOS/nixpkgs/pull/421201.
Honestly I'd even be fine with leaving haskellPackages.gi-vips broken for a while because that's a library without users in Nixpkgs.
