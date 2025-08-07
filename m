From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql18Packages: fix build or mark as broken
Date: Thu, 07 Aug 2025 15:40:08 +0000
Message-ID: <429371.c3164756456@nixpkgs.nixlore.dev>
In-Reply-To: <429371@nixpkgs.nixlore.dev>
References: <429371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429371#issuecomment-3164756456
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the same reasoning applies to all pg extensions that are currently not supporting PG 18, yet. So I still think we should do this for all of them - or don't bother. A single build that exits after a few seconds because it doesn't support this version also doesn't change much for hydra, while 20-ish builds.. make a bit more of a difference.
