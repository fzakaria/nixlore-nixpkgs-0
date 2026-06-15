From: "Seudonym" <Seudonym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Mon, 15 Jun 2026 02:37:46 +0000
Message-ID: <529449.c4704031859@nixpkgs.nixlore.dev>
In-Reply-To: <529449@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#issuecomment-4704031859
X-GitHub-Login: Seudonym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the PATCH that this module has been changed to sufficiently make sure that its impossible that previously applied options that are now removed survive an apply from a previous deployment?

This should be broken. Options that were removed in the nix configuration should still persist after redeploying since `PATCH` never "undoes" them. Not immediately sure how to fix this, will take a look
