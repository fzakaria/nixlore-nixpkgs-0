From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python2Packages.buildPytonPackage: restructure with lib.extendMkDerivation
Date: Wed, 29 Apr 2026 18:57:09 +0000
Message-ID: <481423.r4199896583@nixpkgs.nixlore.dev>
In-Reply-To: <481423@nixpkgs.nixlore.dev>
References: <481423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481423#pullrequestreview-4199896583
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM on first read. Looks to mirror closely previous behaviour and the python3 refactor.

Not tested.

I assume 26.05 being in breaking-changes freeze doesn't block this PR; python2 is EOL anyway and is theoretically more broken _without_ this PR, even if this PR does represent a significant refactor.

Edit: if the python2 package set really is reduced to 4 packages now, this should be easier to merge safely. Does that also apply to potential backporting, though?

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
