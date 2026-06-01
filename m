From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Mon, 01 Jun 2026 09:34:32 +0000
Message-ID: <517382.c4591315692@nixpkgs.nixlore.dev>
In-Reply-To: <517382@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#issuecomment-4591315692
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I'll have to go back to a solution like the first one that rewrites the `.config` entries directly instead of trusting `make config` to carry the sentinel through.

And I guess if you'd document in a Perl comment why that has to be done (v.s simply substituting `.config`), it will be more convincing. For reference, the PR was in that state [here](https://github.com/NixOS/nixpkgs/pull/517382#discussion_r3259996384).
