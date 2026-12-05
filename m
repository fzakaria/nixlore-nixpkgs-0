From: "loynoir" <loynoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/security-ca-rollover
Date: Sat, 05 Dec 2026 12:24:06 +0000
Message-ID: <597847.c7437917319@nixpkgs.nixlore.dev>
In-Reply-To: <597847@nixpkgs.nixlore.dev>
References: <597847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597847#issuecomment-7437917319
X-GitHub-Login: loynoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not update the system and switch to the latest (up-to-date) generation?

In the abstract, the fact that `A@t₁ + B@t₁ + ... + Z@t₁` is perfectly functional does not guarantee that `A@t₂ + B@t₂ + ... + Z@t₂` will be.

Rolling updates are not guaranteed to be a silver bullet. I once had to use the Arch Linux Archive because updating to the newest mimalloc caused segfaults; the issue was closed after about five or six days.

But if `CA@t₁ + A@t₁ + B@t₁ + ... + Z@t₁` is perfectly functional, then I think `CA@t₂ + A@t₁ + B@t₁ + ... + Z@t₁` should also be fine.
