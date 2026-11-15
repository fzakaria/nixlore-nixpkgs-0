From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: 1.28.0 -> 1.29.0
Date: Sun, 15 Nov 2026 19:50:38 +0000
Message-ID: <587740.c6900301912@nixpkgs.nixlore.dev>
In-Reply-To: <587740@nixpkgs.nixlore.dev>
References: <587740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587740#issuecomment-6900301912
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
┃ error: hash mismatch in fixed-output derivation '/nix/store/clp12r9019idi9djjds7cpd4yllm3hrp-matrix-authentication-service-pnpm-deps.drv':
┃            likely URL: (unknown)
┃             specified: sha256-nTBLC6nNbXWEQfM6WOabWwQiIC8dyjKF2Hj86PMG/fs=
┃                   got: sha256-8b16IC7V1LnGRMuwlVxqZS/JN5w2y+WqE3JYtHFmuDg=
┃         expected path: /nix/store/cf6llxn4g9mwxdiy702xwjjlzxg5q6rq-matrix-authentication-service-pnpm-deps
┃              got path: /nix/store/1rn18y576kqjkvnrfgwx34xqbi56zy0g-matrix-authentication-service-pnpm-deps
```
Now I'm confused.

EDIT: Ah, just needs another updated hash now?
