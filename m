From: "SUBHAM-ROY" <SUBHAM-ROY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptvnator: 0.24.0 -> 0.25.0
Date: Mon, 23 Nov 2026 04:16:30 +0000
Message-ID: <586562.c7091439343@nixpkgs.nixlore.dev>
In-Reply-To: <586562@nixpkgs.nixlore.dev>
References: <586562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586562#issuecomment-7091439343
X-GitHub-Login: SUBHAM-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.

1. Not intended — fixed in 222fa5f6c7a0. The `hosted-backend` entry now uses upstream's allowlist (`["main.cjs", "tv-setup/**/*"]`) instead of the generic filter. Rebuilt and verified: `hosted-backend` in `app.asar` now contains only `main.cjs` and `tv-setup/`.

2. Good catch — #2182 was indeed closed unmerged. Reworded the comment (and the commit message) to the actual drop condition: remove the patch once upstream pins `@swc/core` >= 1.16.20.

(AI-assisted reply, reviewed by me.)
