From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Wed, 31 Dec 2025 00:09:29 +0000
Message-ID: <473846.c3700896213@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3700896213
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced this was very useful for this particular PR (though perhaps useful more generally?). Most of the packages I've seen I think were already failing for one reason or another. But maybe it's useful to confirm on a separate machine that the attributes that were changed did build.

For example, 31 of the failures were on a mismatched hash.
