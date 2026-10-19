From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 19 Oct 2026 19:29:54 +0000
Message-ID: <569770.c6275518317@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6275518317
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Kept the binary wrapper: --run isn't supported there, and OPENCODE_DISABLE_AUTOUPDATE already covers the automatic updater. Easy to switch back to makeWrapper if you'd rather have the explicit upgrade/uninstall guard.

Yes, you would need to move to `makeWrapper`. We didn't have the guard until now. So, we could maybe discuss to add it later -> non-blocking.

> One heads-up for Home Manager

I'm currently working on it to update home-manager for v2. I'll open a PR in the near future.
