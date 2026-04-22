From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: skip failing test on hydra
Date: Wed, 22 Apr 2026 09:05:33 +0000
Message-ID: <512137.c4294941224@nixpkgs.nixlore.dev>
In-Reply-To: <512137@nixpkgs.nixlore.dev>
References: <512137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512137#issuecomment-4294941224
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least all the nixos-unstable and nixpkgs-unstable builds succeeded eventually, partially due to restarts (their output path is on the official cache).
- https://hydra.nixos.org/build/326614948#tabs-details
- https://hydra.nixos.org/build/326614946#tabs-details
- https://hydra.nixos.org/build/326734883#tabs-details
- https://hydra.nixos.org/build/326734884#tabs-details
- https://hydra.nixos.org/build/326734887#tabs-details
- https://hydra.nixos.org/build/326734886#tabs-details

So I'm not sure if we should skip this test if it only fails in rare cases.
