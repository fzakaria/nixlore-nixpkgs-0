From: "sgiath" <sgiath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.13 -> 1.4.0
Date: Sat, 22 Aug 2026 20:02:56 +0000
Message-ID: <519796.c5382335487@nixpkgs.nixlore.dev>
In-Reply-To: <519796@nixpkgs.nixlore.dev>
References: <519796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519796#issuecomment-5382335487
X-GitHub-Login: sgiath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`anytype` has this error on my system, seems unrelated to `bun` changes:

```
error: hash mismatch in fixed-output derivation '/nix/store/2wd5di6qmnlpbyjwdqi672l578lcjbri-anytype-node_modules-0.56.1.drv':
         specified: sha256-i2GPGi7LgIy8y+//rR0H+vX+bc/v2NKd7xGLargd044=
            got:    sha256-AyP0JDVQFicf/BE2AdZL4IhK6Tm0qJlf23MfqObZO00=
error: Cannot build '/nix/store/p53912276rfzhpgpq72v64gjwqj7017n-anytype-0.56.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lxa1mwwc946vv5gg042mcmsccrpripva-anytype-0.56.1
```
