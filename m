From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perfect_dark: fix hash
Date: Sun, 19 Jul 2026 08:19:35 +0000
Message-ID: <543386.c5015006129@nixpkgs.nixlore.dev>
In-Reply-To: <543386@nixpkgs.nixlore.dev>
References: <543386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543386#issuecomment-5015006129
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, that's super weird...

`nix build -L --impure github:NixOS/nixpkgs#perfect_dark` succeed because I have the built artifact in my nix store, but

`nix build --rebuild  -L --impure github:NixOS/nixpkgs#perfect_dark` fails because of the hash mismatch.

I'm 100% sure it used to build on my machine (the proof it being in my store) but I don't have any logs for it, and hydra also won't because `unfree`...

I would like to investigate this a little bit more before moving on with simply updating the hash if you don't mind.
