From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Sat, 27 Jun 2026 19:32:13 +0000
Message-ID: <531887.c4820714303@nixpkgs.nixlore.dev>
In-Reply-To: <531887@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#issuecomment-4820714303
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ser:

> Sorry, but the outcome is not clear to me.

The goal of this PR was to setup the foundation for upgrading the nixos module and make the components available to those that manage stalwart outside of the nixos module.

>     • Can we upgrade stalwart right now from 15 to 16?


If you are referring to using `stalwart_0_16` with `services.stalwart.*`, then it is not safe to upgrade. It has not been updated to accommodate the new configuration pattern upstream has implemented.

> • if not, do we need to modify configuration to stay with 15?

The `stalwart` alias continues to point to `v0.15.5` (`stalwart_0_15`). Modifications to nix configuration are not necessary to stay on `0.15.5`.
