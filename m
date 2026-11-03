From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opencode
Date: Tue, 03 Nov 2026 13:03:49 +0000
Message-ID: <582673.c6604545526@nixpkgs.nixlore.dev>
In-Reply-To: <582673@nixpkgs.nixlore.dev>
References: <582673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582673#issuecomment-6604545526
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened #582675, but when trying to repro, I didn't get the same hash as you:
```
error: hash mismatch in fixed-output derivation '/nix/store/21skk8sq4hdchfh35p49gfs5j7r7b75y-opencode-node_modules-2.2.5.drv':
         specified: sha256-aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaY=
            got:    sha256-prx9dX7kUvs/E3zopkaPk5LXh3xJAy5sZeum/W8L7cA=
```
