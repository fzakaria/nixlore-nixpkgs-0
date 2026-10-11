From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Sun, 11 Oct 2026 11:11:32 +0000
Message-ID: <571418.c6108408775@nixpkgs.nixlore.dev>
In-Reply-To: <571418@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#issuecomment-6108408775
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to try the PR, but both photocraft (and other apps) and the craft-fonts PR modify maintainer-list.nix, which results in a failed patch.

```nix
❯ tack patch update nixpkgs
tack: nixpkgs: apply https://github.com/NixOS/nixpkgs/pull/572622, the hunks that failed are in patches/nixpkgs/pr-572622.patch.rej: maintainers/maintainer-list.nix: error applying hunk #1
captured external edit
tack: 1 pin(s) failed to settle their patches
```
