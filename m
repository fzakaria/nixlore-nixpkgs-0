From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] codex: 0.92.0 -> 0.103.0
Date: Thu, 19 Feb 2026 18:49:07 +0000
Message-ID: <491863.c3929221964@nixpkgs.nixlore.dev>
In-Reply-To: <491863@nixpkgs.nixlore.dev>
References: <491863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491863#issuecomment-3929221964
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See #486323 and why that PR is still open [#486323 (comment)](https://github.com/NixOS/nixpkgs/pull/486323#issuecomment-3901246959).

@delafthi 

Thanks, I checked that thread.

My understanding is #486323 was blocked because #486983 was only in `staging` (not yet in `master`). This PR now uses `cargoLock` + in-tree `Cargo.lock` to avoid that path.

If preferred, we can treat this as a temporary fix until the original blocker path fully lands in `master`. `codex` is currently quite outdated in `master`, and many users (especially in workplace environments pinned to nixpkgs-only sources) need a near-term update.

Would you still prefer waiting, or this approach would be acceptable for now?
