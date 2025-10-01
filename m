From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: add `nixpkgs.patches` option
Date: Wed, 01 Oct 2025 15:29:32 +0000
Message-ID: <447744.c3356974994@nixpkgs.nixlore.dev>
In-Reply-To: <447744@nixpkgs.nixlore.dev>
References: <447744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447744#issuecomment-3356974994
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A pretty nice change, I see no problems with the implementation either.

A shame that we can't avoid needing to instantiate `pkgs` just for the `applyPatches` function, but that's not something that can be trivially changed.
