From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sun, 31 Aug 2025 18:58:50 +0000
Message-ID: <436358.r3171760876@nixpkgs.nixlore.dev>
In-Reply-To: <436358@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#pullrequestreview-3171760876
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really not (yet) qualified to review these code changes. I'm willing to do some testing though. I'll also rebase my 9.0.0 -> 9.1.0(-rc-1) PR on top of this when the time comes.

I ran `nixpkgs-review pr 436358` on `aarch64-darwin` and `aarc64-linux` and it seemed to be a no-op which seems weird.  (I did a post-result on both of them)
