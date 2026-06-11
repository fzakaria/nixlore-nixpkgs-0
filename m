From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openclaw: 2026.6.1 -> 2026.6.5
Date: Thu, 11 Jun 2026 21:58:38 +0000
Message-ID: <530705.c4685463563@nixpkgs.nixlore.dev>
In-Reply-To: <530705@nixpkgs.nixlore.dev>
References: <530705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530705#issuecomment-4685463563
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just confirmed it's unchanged @mkg20001 

```
error: hash mismatch in fixed-output derivation '/nix/store/ldd80b3k4kb70435mg96lgl0r1niw319-openclaw-pnpm-deps.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-7RQJAVWqhauG8JrF8AD1VU1IJRM+SH05aHAfmFaXraU=
error: Cannot build '/nix/store/p3jw8js60mc1zqd098ipdja9la2dx78x-openclaw-2026.6.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dbx9l6bydfxhmsdls5hnssvxw4lyj2a5-openclaw-2026.6.5
error: Build failed due to failed dependency
```
