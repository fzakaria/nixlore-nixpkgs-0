From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: add hello test
Date: Wed, 27 May 2026 19:15:32 +0000
Message-ID: <523017.c4557875919@nixpkgs.nixlore.dev>
In-Reply-To: <523017@nixpkgs.nixlore.dev>
References: <523017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523017#issuecomment-4557875919
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I initially thought of this test was to easily "decouple" a Bun failure from downstream issues. If you think this test is not necessary, feel free to close the PR. Either way, I think, a decision has to be made whether to move this forward or not. And I am neutral on this. I am no longer thinking this is very needed. Since if downstream breaks, something downstream will catch failure, albeit at a likely longer time cost.
