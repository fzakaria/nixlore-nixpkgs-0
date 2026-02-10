From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: init at unstable-2025-01-21
Date: Tue, 10 Feb 2026 22:30:27 +0000
Message-ID: <483141.c3881086066@nixpkgs.nixlore.dev>
In-Reply-To: <483141@nixpkgs.nixlore.dev>
References: <483141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483141#issuecomment-3881086066
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think everything is working now. I'll proceed to merge tomorrow unless anyone objects?

No worries on my side... expect that I'm still getting the hash mismatch error:
```
xla> INFO: Build completed successfully, 0 total actions
xla> buildPhase completed in 31 seconds
xla> Running phase: installPhase
xla> installPhase completed in 32 seconds
error: hash mismatch in fixed-output derivation '/nix/store/niwx3sqg47l2m89bm5rp94iwnqd6hzw1-xla-0-unstable-2025-01-21-deps.tar.gz.drv':
         specified: sha256-UID3A+dCIf8Na4go4YNNQfh6x7MyIgC/Nng+5CR0fSY=
            got:    sha256-mZ6mfckVgjaWx5tZUC0++7cTYkXsCplwwZMjBs8jPWw=
```
