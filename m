From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.panel: 1.9.4 -> 1.10.0
Date: Wed, 04 Nov 2026 00:25:52 +0000
Message-ID: <582341.r5761445895@nixpkgs.nixlore.dev>
In-Reply-To: <582341@nixpkgs.nixlore.dev>
References: <582341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582341#pullrequestreview-5761445895
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello,
Thanks for the modification, but I think there is a mistake in the modification : the panel-material-ui package is still there, it will conflict with the other PR.

When I suggested to split the commit in two, what I had in mind was to do it the same PR, this one. Sorry for the misunderstanding 😕

You can either :
- **split in two commits here and close the other one (I think it’s the easiest)**
- wait for the other one to be merged and mark this one as draft in the meantime (but there will be dependency problems)
