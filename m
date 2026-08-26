From: "memk" <memk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beads: 1.0.3 -> 1.2.2
Date: Wed, 26 Aug 2026 06:40:18 +0000
Message-ID: <556633.c5421576672@nixpkgs.nixlore.dev>
In-Reply-To: <556633@nixpkgs.nixlore.dev>
References: <556633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556633#issuecomment-5421576672
X-GitHub-Login: memk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: the auto-update bot (`nixpkgs-update`) has been silently failing on this package every week since ~2026-05-20 (attempted 1.0.4, 1.0.5, 1.1.0, 1.1.2, 1.2.2 — all hit the same `TestInstallHooksBeads_WorktreeAccess` sandbox failure fixed here). This PR closes that ~3-month auto-update gap.
