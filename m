From: "medetcan" <medetcan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cline: init at 3.0.44
Date: Mon, 20 Jul 2026 18:22:40 +0000
Message-ID: <543246.c5025701660@nixpkgs.nixlore.dev>
In-Reply-To: <543246@nixpkgs.nixlore.dev>
References: <543246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543246#issuecomment-5025701660
X-GitHub-Login: medetcan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @notklea.

I've addressed both points:

1. **Removed the comment block at the top of `package.nix`** (L1-4) — you're right that `passthru.updateScript` is already wired and `@r-ryantm`/`nix-update` handle version bumps via that mechanism. The update script comment was redundant.

2. **Rewrote the PR body to use the standard nixpkgs template** — the previous body had a custom/modified checklist. I've now used the actual `PULL_REQUEST_TEMPLATE.md` format with all the standard items, links, and checkboxes filled in. Let me know if anything else looks off.

Built and tested on `aarch64-darwin` (native) and `aarch64-linux` (via container); not blocking on `x86_64-linux` as it was only evaluated.
