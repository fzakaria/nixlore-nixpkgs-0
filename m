From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple packages won't open anymore after rebuild (chromium, vesktop, signal-desktop, gimp)
Date: Sat, 07 Feb 2026 21:51:37 +0000
Message-ID: <488074.c3865565748@nixpkgs.nixlore.dev>
In-Reply-To: <488074@nixpkgs.nixlore.dev>
References: <488074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488074#issuecomment-3865565748
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`fsck`](https://en.wikipedia.org/wiki/Fsck) your filesystems, do a store repair, and make sure your system shuts down safely. This isn't a bug.
