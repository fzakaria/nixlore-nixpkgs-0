From: "Teth-IO" <Teth-IO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: 6.0.2 -> 6.0.3
Date: Fri, 23 Jan 2026 09:22:15 +0000
Message-ID: <479281.c3789249480@nixpkgs.nixlore.dev>
In-Reply-To: <479281@nixpkgs.nixlore.dev>
References: <479281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479281#issuecomment-3789249480
X-GitHub-Login: Teth-IO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same here, the hash mismatch

```
error: hash mismatch in fixed-output derivation '/nix/store/z68fciybr6xfalsywqsqk3bik3pl37z4-source.drv':
         specified: sha256-11ZqCqFKJexMRH73IEBRuNx5Dxf4aMHlShwull0z4hI=
            got:    sha256-RNa3i+Qf/cPE+TvYFt5FjbQcHgep3z/XBzno/EyJ3EQ=
error: Cannot build '/nix/store/l9whpdrbsv0p1pwga7d6qq5miydpp2dc-owncloud-client-6.0.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f1c2y82kivqd4fd753kjwyc50fzq5g81-owncloud-client-6.0.3
```
