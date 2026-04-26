From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aprutil: unbreak Darwin/LLVM compilation, unvendor patch
Date: Sun, 26 Apr 2026 13:35:31 +0000
Message-ID: <513395.c4322144461@nixpkgs.nixlore.dev>
In-Reply-To: <513395@nixpkgs.nixlore.dev>
References: <513395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513395#issuecomment-4322144461
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative solution - set `env.NIX_CFLAGS_COMPILE = "-std=gnu17";` - the project doesn't look likely to make another release anytime soon, so it could prevent future compiler updates breaking it again.
