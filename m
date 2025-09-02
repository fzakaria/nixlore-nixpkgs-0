From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.138.1 -> 1.140.1
Date: Tue, 02 Sep 2025 21:33:42 +0000
Message-ID: <437776.c3246872810@nixpkgs.nixlore.dev>
In-Reply-To: <437776@nixpkgs.nixlore.dev>
References: <437776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437776#issuecomment-3246872810
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should also probably figure out how to fix the update script.

I decided to drop the update script for now.
It's supposed to be revamped for https://github.com/NixOS/nixpkgs/issues/433846 anyway and `nix-update` updates everything except for the cli version (for which I added a sanity check) and geodata (which we really don't have to update that frequently anyway).
