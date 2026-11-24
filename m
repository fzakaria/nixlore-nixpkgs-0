From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datalad: migrate wrapper to by-name
Date: Tue, 24 Nov 2026 21:04:06 +0000
Message-ID: <592364.c7144431883@nixpkgs.nixlore.dev>
In-Reply-To: <592364@nixpkgs.nixlore.dev>
References: <592364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592364#issuecomment-7144431883
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I based it off the pattern in existing by-name packages:

examples:

guyc@nixos ~/n/p/by-name ((82d904e1))> grep -R "python3Packages.toPythonApplication"
ad/advent-of-code-data/package.nix:python3Packages.toPythonApplication python3Packages.advent-of-code-data
an/androguard/package.nix:python3Packages.toPythonApplication python3Packages.androguard
ap/apksigcopier/package.nix:{ python3Packages }: python3Packages.toPythonApplication python3Packages.apksigcopier
ca/cairosvg/package.nix:python3Packages.toPythonApplication python3Packages.cairosvg
ca/cardimpose/package.nix:{ python3Packages }: python3Packages.toPythonApplication python3Packages.cardimpose
