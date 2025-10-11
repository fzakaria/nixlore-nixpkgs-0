From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.{lix_2_93,git}.perl-bindings: init
Date: Sat, 11 Oct 2025 06:39:33 +0000
Message-ID: <435681.c3392984906@nixpkgs.nixlore.dev>
In-Reply-To: <435681@nixpkgs.nixlore.dev>
References: <435681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435681#issuecomment-3392984906
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not planning to invest any effort in fixing nix-serve against lix or changing the lix perl bindings, personally.

Just took me a bit to wrap my head around all this, given that I'm simultaneously on *nixos-unstable* and *nixos-25.05*, and the CI failures I experienced on the former being new. However as you explained it does turn out that *nix-serve* did in fact not work on unstable, so fixing these attrs won't actually fix any software as far as I can tell (since *hydra* is a whole different story altogether).

Never mind my earlier comments then ^^"
