From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkosi: 26 -> 27
Date: Thu, 03 Sep 2026 22:37:10 +0000
Message-ID: <559676.c5533032667@nixpkgs.nixlore.dev>
In-Reply-To: <559676@nixpkgs.nixlore.dev>
References: <559676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559676#issuecomment-5533032667
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR does introduce an instance of `overrideAttrs`: the alternative is to add an option like `useNixPaths` to systemd's nix derivation, which defaults to `true` and is set to `false` for `systemdForMkosi`.
