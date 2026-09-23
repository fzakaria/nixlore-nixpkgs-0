From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-bug: 0.10.1 -> 0.11.0
Date: Wed, 23 Sep 2026 20:05:22 +0000
Message-ID: <565938.c5802070442@nixpkgs.nixlore.dev>
In-Reply-To: <565938@nixpkgs.nixlore.dev>
References: <565938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565938#issuecomment-5802070442
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess interleaving the pnpm hooks with the main Go build is a bad idea, so I'm putting it in a separate derivation
