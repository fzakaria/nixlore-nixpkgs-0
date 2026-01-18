From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `luaPackages` are not spliced correctly
Date: Sun, 18 Jan 2026 23:21:42 +0000
Message-ID: <481454.c3765866438@nixpkgs.nixlore.dev>
In-Reply-To: <481454@nixpkgs.nixlore.dev>
References: <481454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481454#issuecomment-3765866438
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made luaPackages use makeScopeWithSplicing in https://github.com/nixos/nixpkgs/commit/ec35f6341bc64bea3cfd4f384085c6c28f3590b8

A month before that I fixed an eval failure on cross in luaPackages in https://github.com/nixos/nixpkgs/commit/4a257755460272f8a2287c7afdcd4f332a9c44fb

Now that fix should be removed and the issue will be resolved
