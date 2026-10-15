From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Thu, 15 Oct 2026 01:03:50 +0000
Message-ID: <573885.r5526718479@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#pullrequestreview-5526718479
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~if you're going to slop things up can you at least use the latest opus and not 4.8~~

anund has given good feedback already.
there are more slop comments than i could be bothered to point out. generally, a comment justifying each dep is not reasonable.

LLVM changes should be split out to be reviewed separately.

will need to wait for branchoff if done in place in the default rocmPackages alias.
not sure how well the ecoysystem is ready for the TheRock move, if it's a mix/mess and many reverse deps will be broken we probably want a split with rocmPackages_10
