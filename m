From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.mkDerivation: convert any/all cabal files to unix nls
Date: Mon, 08 Jun 2026 04:31:30 +0000
Message-ID: <446922.c4645499882@nixpkgs.nixlore.dev>
In-Reply-To: <446922@nixpkgs.nixlore.dev>
References: <446922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446922#issuecomment-4645499882
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This leads to really terse and confusing errors if a user accidentally has no cabal files in the folder:
```
BNFC> source root is source
BNFC> Running phase: patchPhase
BNFC> sed: no input files
error: builder for '/nix/store/zk2mkrb7vpfs7wnl1gf5nhz1i4nxb6il-BNFC-2.9.6.3-unstable-2026-05-08.drv' failed with exit code 4;
```
