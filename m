From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk: segfault in ObjectSynchronizer::inflate
Date: Tue, 02 Jun 2026 01:47:13 +0000
Message-ID: <526834.c4597997317@nixpkgs.nixlore.dev>
In-Reply-To: <526834@nixpkgs.nixlore.dev>
References: <526834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526834#issuecomment-4597997317
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect --first-parent` fingers cad22e7d996aea55ecab064e84834289143e44a0 as the first bad commit. That's a staging-next merge, naturally.

`git bisect --first-parent` between the parents of that merge is going more slowly since I'm spending more time building openjdk (or, really, *failing* to build openjdk on commits where the build was broken). I'll continue this tomorrow.
