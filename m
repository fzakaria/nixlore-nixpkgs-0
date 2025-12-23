From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Tue, 23 Dec 2025 17:03:50 +0000
Message-ID: <465497.c3687352445@nixpkgs.nixlore.dev>
In-Reply-To: <465497@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#issuecomment-3687352445
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 7e085677f9961b1bf06f292198614e2bdeede9d4 broke `nix build git+https://git.afnix.fr/afnix/nix-gerrit#gerrit.src --rebuild --override-input nixpkgs "github:nixos/nixpkgs?rev=7e085677f9961b1bf06f292198614e2bdeede9d4`, was it intended?

It seems like this commit is not achieving its intended effect as tags are indeed not fetched where it was expected before.

This should probably be reverted as it's breaking backward compatibility?
