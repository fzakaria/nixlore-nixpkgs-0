From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gtk-frdp: 0-unstable-2026-04-24 -> 0-unstable-2026-07-24
Date: Tue, 08 Sep 2026 21:21:38 +0000
Message-ID: <560617.r5147124547@nixpkgs.nixlore.dev>
In-Reply-To: <560617@nixpkgs.nixlore.dev>
References: <560617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560617#pullrequestreview-5147124547
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that `gtk-frdp` and `gnome-connections` build on `x86_64-linux`
- Verified basic functionality of `gnome-connections` for a SPICE and an RDP connection on `x86_64-linux`
- Verified that `gnome-connections` crashes on `x86_64-linux` when using an RDP connection _before_ the changes made in this PR
  - Verified that this doesn't happen anymore when using an RDP connection _after_ the changes made in this PR

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: thunze <thunze@users.noreply.github.com>
