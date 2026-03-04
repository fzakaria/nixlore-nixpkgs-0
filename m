From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsduck: 3.40-4165 -> 3.44-4676; build fixes
Date: Wed, 04 Mar 2026 21:25:32 +0000
Message-ID: <454832.c4000392408@nixpkgs.nixlore.dev>
In-Reply-To: <454832@nixpkgs.nixlore.dev>
References: <454832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454832#issuecomment-4000392408
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to 3.43-4549 (latest stable) and added:
- `passthru.tests.version` — Hydra-friendly version test ✅
- `passthru.updateScript` — future bumps via `nix-update` / r-ryantm
- `utimes-fix.patch` — Darwin build fix (missing `<sys/time.h>`, upstream-fixed on master)
