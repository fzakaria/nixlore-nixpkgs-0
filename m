From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-vpg: fix build with system aws-lc
Date: Tue, 10 Nov 2026 12:24:15 +0000
Message-ID: <585727.r5841733869@nixpkgs.nixlore.dev>
In-Reply-To: <585727@nixpkgs.nixlore.dev>
References: <585727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585727#pullrequestreview-5841733869
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The glitchtip failure is expected as #585726 and #585728 are also needed. The change LGTM and makes the package build, however I think it's best if you combine all three changes in the same PR as per your comment in #585728 (especially since you're adding your account to the maintainers.nix as well there).

Approving since this works, but I'll happily review #585728 if you end up combining the PRs as well.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585727`
Commit: `a5af528f81a271562b7ba296709964bb5bdab8b7`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- glitchtip

  ✅ 2 packages built:

- python314Packages.django-vpg
- python313Packages.django-vpg

Reviewed-by: Erethon <Erethon@users.noreply.github.com>
