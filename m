From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-25.05] treewide: pytestFlagsArray -> enabledTestPaths (trivial)
Date: Sun, 31 Aug 2025 19:15:18 +0000
Message-ID: <438727.c3240354196@nixpkgs.nixlore.dev>
In-Reply-To: <438727@nixpkgs.nixlore.dev>
References: <438727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438727#issuecomment-3240354196
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I _assume_ that @mdaniels5757 just went through PRs with backport label, but without "has port to stable" label and did the missing backport. But it was actually you, @ShamrockLee, who added that backport label in the first place ;)

Your assumption is correct :).

I'd support a backport (assuming that this is indeed non-breaking) for the reason you say: in my experience, backporting treewides significantly improves the odds that an automatic backport will succeed. And it's harder to backport the changes from a treewide only as to one file.
