From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins: update on 2026-05-24
Date: Sun, 24 May 2026 16:11:09 +0000
Message-ID: <523634.c4529283333@nixpkgs.nixlore.dev>
In-Reply-To: <523634@nixpkgs.nixlore.dev>
References: <523634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523634#issuecomment-4529283333
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it has always been committed in this way for these packages but I think the commits should be split into

- yaziPlugins.clipboard: 0-unstable-2026-05-20 → 0-unstable-2026-05-22
- yaziPlugins.close-and-restore-tab: 0-unstable-2025-05-29 → 0-unstable-2026-05-23

to align with commit convention documented https://github.com/NixOS/nixpkgs/blob/61c388735c4be4f785773a6d715a0985079551f1/pkgs/README.md#commit-conventions
