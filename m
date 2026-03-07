From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Sat, 07 Mar 2026 00:13:18 +0000
Message-ID: <495303.c4014915814@nixpkgs.nixlore.dev>
In-Reply-To: <495303@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-4014915814
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> without that i had under the impression that implementation got easier

You're right, that made the implementation in the other PRs simpler but for the consumer option and provider option generator. (Not sure how to correctly call that part, I'm talking about https://github.com/NixOS/nixpkgs/pull/485453/changes#diff-6f2c3b22633946b34d7d8179bb3bb3dbb5767164cd4d491cc2c84ab03c730b1f and https://github.com/NixOS/nixpkgs/pull/432529/changes#diff-52f2397a5f73a560e904e384c5d1c554c844c46db1d372afb7758d53b9de1a7e). With this PR I wanted to show that contracts are usable without that code which in the end complicates things. We can always go back to those PRs when a few contracts are established. This should make the discussions more concrete.
