From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 13:36:10 +0000
Message-ID: <433057.c3179374842@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3179374842
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, Zstandard was backported late. I believe there are other backported things in 2.3 that aren’t in 2.4, though, like structured attributes stuff.

(The cache doesn’t actually use Zstandard yet, so I think no practical compat break even though a declared one. It’s worth noting that the versions of NixOS old enough to ship with 2.3 don’t support it, though, so in terms of “long eval‐compatibility timeline” it’s effectively a 2.4 requirement.)
