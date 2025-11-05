From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added nixpkg for the Brother DCP-T730DW printer.
Date: Wed, 05 Nov 2025 18:33:42 +0000
Message-ID: <450466.c3492744196@nixpkgs.nixlore.dev>
In-Reply-To: <450466@nixpkgs.nixlore.dev>
References: <450466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450466#issuecomment-3492744196
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkDerivation` supports `srcs` instead of just a single `src` ([example](https://github.com/NixOS/nixpkgs/blob/5be4721b6302e189fa5d28ae449c37d62db65f0a/pkgs/by-name/ro/rose-pine-cursor/package.nix#L11)), with which you could probably fetch both drivers and then apply the `installPhase` script in a for loop. I haven't done anything like that before myself, but it seems possible and definitely cleaner than duplicating pretty much all code between two packages.
