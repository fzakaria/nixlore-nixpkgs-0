From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: add license information
Date: Thu, 15 Oct 2026 20:29:10 +0000
Message-ID: <540767.c6201628243@nixpkgs.nixlore.dev>
In-Reply-To: <540767@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767#issuecomment-6201628243
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should have a procedure to check for new packages with ambiguous / missing licenses when we bump the tree. Any recommendation? Grep the json files?

And maybe keep a list of things that we checked, but decided not to override. I left them in [comments](https://github.com/Kupac/nixpkgs/commit/0a9eb9954efe5cc9d5226e4fa0f16b5a15544c7b#diff-2fac3552d3301dbb811b2a1ac35e8ea9481a14e0ccef08a29c73d0fc9a357a72R473-R474) at the end of the list, but they were removed from this PR. Maybe there's some other way to list them.
