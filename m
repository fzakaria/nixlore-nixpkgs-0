From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pfstools: drop
Date: Fri, 27 Feb 2026 09:23:50 +0000
Message-ID: <494601.c3971767691@nixpkgs.nixlore.dev>
In-Reply-To: <494601@nixpkgs.nixlore.dev>
References: <494601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494601#issuecomment-3971767691
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change to `hackage-packages.nix` is not correct since it wouldn't be generated this way. However, if you run `./maintainers/scripts/haskell/regenerate-hackage-packages.nix --fast` on your branch, it should be fine.
