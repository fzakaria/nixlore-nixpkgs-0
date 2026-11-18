From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] treewide: fix update bot failures, batch 9 (no rebuilds)
Date: Wed, 18 Nov 2026 19:30:27 +0000
Message-ID: <590018.c6989279693@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018#issuecomment-6989279693
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for finding the updateScript error of `emacsPackages.elpaca`.  Its "fix" in this PR is not correct.  I propose a different fix in #590034.  Please remove `emacsPackages.elpaca` from this PR.
