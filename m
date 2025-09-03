From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4brains: init at 1.1.0
Date: Wed, 03 Sep 2025 22:38:18 +0000
Message-ID: <436597.c3251028392@nixpkgs.nixlore.dev>
In-Reply-To: <436597@nixpkgs.nixlore.dev>
References: <436597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436597#issuecomment-3251028392
X-GitHub-Login: tropf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a brief discussion w/ @SuperSandro2000 about patches in-tree vs out-of-tree.
In favor of maintainability I've moved the patches back in-tree; otherwise any other maintainer would have to copy them back into the tree before doing anything.
(And their 4K size is not large enough to worry about.)
