From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpi: 5.0.10 -> 5.0.11
Date: Mon, 21 Sep 2026 02:25:01 +0000
Message-ID: <562579.c5754596316@nixpkgs.nixlore.dev>
In-Reply-To: <562579@nixpkgs.nixlore.dev>
References: <562579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562579#issuecomment-5754596316
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa this currently fails to build on staging with this error:

```
error: hash mismatch in fixed-output derivation '/nix/store/i4dx8mja6y9bi2plywz2bjc8jillryjh-openmpi-5.0.11.tar.bz2.drv':
         specified: sha256-cfQk150IotqRWeOrK9xGcgRXVgLCdE1E0aqYJ7xVvY4=
            got:    sha256-5mijxKzVDEHcIEyKbdmKYR4PJq+Jz2d1d/qb6KJpgAM=
```
