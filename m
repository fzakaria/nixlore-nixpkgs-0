From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide(python): format using ruff
Date: Wed, 17 Dec 2025 01:01:20 +0000
Message-ID: <471048.c3663103475@nixpkgs.nixlore.dev>
In-Reply-To: <471048@nixpkgs.nixlore.dev>
References: <471048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471048#issuecomment-3663103475
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I untagged for automatic backport: it is rather unlikely that none of these files will have a merge conflict. :)

The best approach for backporting, once this is merged, would probably be to create a branch based on staging-25.11, cherry-pick the first two commits, then re-run treefmt.
