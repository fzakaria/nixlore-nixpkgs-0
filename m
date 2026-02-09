From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.28.0 -> 10.30.0
Date: Mon, 09 Feb 2026 15:25:31 +0000
Message-ID: <488068.c3872397812@nixpkgs.nixlore.dev>
In-Reply-To: <488068@nixpkgs.nixlore.dev>
References: <488068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488068#issuecomment-3872397812
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

10.29.2 fixed `cdxgen` and `depscan`, but some packages are still newly failing:
- ghostfolio (depends on prisma_6)
- linkwarden (depends on prisma_6)
- prisma_6
- prisma_7
- umami (depends on prisma_6)
