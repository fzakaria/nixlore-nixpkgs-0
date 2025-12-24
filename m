From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Wed, 24 Dec 2025 00:38:19 +0000
Message-ID: <465497.c3688290828@nixpkgs.nixlore.dev>
In-Reply-To: <465497@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#issuecomment-3688290828
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Commit 7e08567 broke nix build git+https://git.afnix.fr/afnix/nix-gerrit#gerrit.src --rebuild --override-input nixpkgs \"github:nixos/nixpkgs?rev=7e085677f9961b1bf06f292198614e2bdeede9d4, was it intended

This is not intended.

@RaitoBezarius Could you help test if PR #473411 now restores the hash compatibility?
