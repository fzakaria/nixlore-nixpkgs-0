From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace lib.trivial.release with hardcode version
Date: Wed, 03 Jun 2026 20:59:08 +0000
Message-ID: <490979.c4616666954@nixpkgs.nixlore.dev>
In-Reply-To: <490979@nixpkgs.nixlore.dev>
References: <490979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490979#issuecomment-4616666954
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't feel competent enough to approve, but the idea sounds sensible.

It also make sense to additionally allow passing `pname` and `version` to `makeSteupHook` if someone do want to set `version`, but let's leave such interface addition to someone who has a use case for it.
