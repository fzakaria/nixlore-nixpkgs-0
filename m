From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.16.1 -> 8.17.1
Date: Sat, 30 Aug 2025 20:50:11 +0000
Message-ID: <429195.c3239534703@nixpkgs.nixlore.dev>
In-Reply-To: <429195@nixpkgs.nixlore.dev>
References: <429195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429195#issuecomment-3239534703
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream fix for the failing vips-gi build has been merged and published as gi-vips 8.0.6: https://github.com/haskell-gi/haskell-gi/pull/475, https://hackage.haskell.org/package/gi-vips-8.0.6

Now we just need to wait for hackage package updates to land in the `staging` branch (and soon in the `master` branch): https://github.com/NixOS/nixpkgs/pull/438380 (gi-vips has been updated to 8.0.6 in this PR)
