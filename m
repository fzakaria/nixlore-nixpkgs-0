From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: enable strictDeps, __structuredAttrs
Date: Sun, 23 Aug 2026 05:55:49 +0000
Message-ID: <555633.c5384503408@nixpkgs.nixlore.dev>
In-Reply-To: <555633@nixpkgs.nixlore.dev>
References: <555633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555633#issuecomment-5384503408
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

confirmed:
`nix store make-content-addressed $(nix-build -A tmux)` returned:
```
'/nix/store/akrxsdihyh2yipp0ygfjfz2ixahpyhi4-tmux-3.7c'
```
before/after changes
