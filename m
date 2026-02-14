From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: folly (x86_64-darwin)
Date: Sat, 14 Feb 2026 20:40:33 +0000
Message-ID: <490461.c3902485299@nixpkgs.nixlore.dev>
In-Reply-To: <490461@nixpkgs.nixlore.dev>
References: <490461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490461#issuecomment-3902485299
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bet this is because of a clang upgrade, but I'm not sure. Can we `nix-diff` the version that worked and the version that doesn't work? It's gotta be a bad dependency right?
