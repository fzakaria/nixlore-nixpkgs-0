From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-26.05] sunshine: 2026.516.143833 -> 2026.914.233613
Date: Sun, 27 Sep 2026 15:14:57 +0000
Message-ID: <566972.c5857092382@nixpkgs.nixlore.dev>
In-Reply-To: <566972@nixpkgs.nixlore.dev>
References: <566972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566972#issuecomment-5857092382
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backport includes `pcre` which was removed later on. Also I've tried it on 26.05 and this version fails to start its server for me, I think it hangs. On restart prints "dumped core". :(
