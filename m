From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glitchtip: fix build with system libs
Date: Tue, 10 Nov 2026 16:20:46 +0000
Message-ID: <585728.r5845354587@nixpkgs.nixlore.dev>
In-Reply-To: <585728@nixpkgs.nixlore.dev>
References: <585728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585728#pullrequestreview-5845354587
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, glitchtip now builds as do django-v(cache|pg). I've also confirmed tulku's githubid matches the one committed in maintainer-list.nix.

This makes some commits of https://github.com/NixOS/nixpkgs/pull/585863 not needed.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585728`
Commit: `f0192fa20e25a44a35d2b1739ab6d12881408149`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- python313Packages.django-vtasks
- python314Packages.django-vtasks

  ✅ 5 packages built:

- python314Packages.django-vcache
- python314Packages.django-vpg
- python313Packages.django-vcache
- python313Packages.django-vpg
- glitchtip

Reviewed-by: Erethon <Erethon@users.noreply.github.com>
