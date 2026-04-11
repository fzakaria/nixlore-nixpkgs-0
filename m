From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysnooper: disable timing-sensitive test on all Darwin
Date: Sat, 11 Apr 2026 17:40:28 +0000
Message-ID: <508810.r4094026795@nixpkgs.nixlore.dev>
In-Reply-To: <508810@nixpkgs.nixlore.dev>
References: <508810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508810#pullrequestreview-4094026795
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Rebuilds were mostly tree-sitter grammars (lightweight) as were the few failures.

Recommend merging to master, not staging, as the tree-sitter grammars are very lightweight and rarely rebuilt (minimal churn).

Reviewed-by: sarahec <sarahec@users.noreply.github.com>
