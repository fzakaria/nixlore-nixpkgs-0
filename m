From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: Address multiple issues with zswap configuration
Date: Tue, 13 Oct 2026 07:21:29 +0000
Message-ID: <517915.r5500084353@nixpkgs.nixlore.dev>
In-Reply-To: <517915@nixpkgs.nixlore.dev>
References: <517915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517915#pullrequestreview-5500084353
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the follow-ups — I went through the changes again and independently verified the kernel facts. Everything checks out. 👍

Fact-check results:
- zbud & z3fold removal in 6.15: confirmed (same patch series; mm/zbud.c present in v6.14, gone in v6.15)
- zpool abstraction removal in 6.18: confirmed (mm/zpool.c present in v6.17, gone in v6.18)

Reviewed-by: luochen1990 <luochen1990@users.noreply.github.com>
