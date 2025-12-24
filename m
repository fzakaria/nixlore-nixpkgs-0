From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix cross compilation
Date: Wed, 24 Dec 2025 02:24:05 +0000
Message-ID: <472619.c3688445295@nixpkgs.nixlore.dev>
In-Reply-To: <472619@nixpkgs.nixlore.dev>
References: <472619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472619#issuecomment-3688445295
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The pinned node is still used at least in `libsignal-node`. I think node LTS is likely to work so I'm not opposed to unpinning it but this can be done in a separate PR.

just to be certain: is this PR good to merge as-is, or would you like me to restore the pinned nodejs in pnpm first (i.e. `pnpm = buildPackages.pnpm_10.override { nodejs = buildPackages.nodejs_22; };` instead of just `pnpm = pnpm_10`)?
