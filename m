From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.arro3: Init at 0.5.1
Date: Wed, 13 Aug 2025 12:46:54 +0000
Message-ID: <433369.r3115857041@nixpkgs.nixlore.dev>
In-Reply-To: <433369@nixpkgs.nixlore.dev>
References: <433369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433369#pullrequestreview-3115857041
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good :-) I see that default.nix packages the three subpackages that arro3 consists of in the same file, which is not standard. I like this approach — it makes maintenance easier and prevents cyclic dependencies and infinite recursion, allowing us to run the full test suite. But there may be someone who does not like it. But I support this solution.

Reviewed-by: kfollesdal <kfollesdal@users.noreply.github.com>
