From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stats: refactor build to data-driven Nix functions
Date: Sun, 23 Aug 2026 22:39:21 +0000
Message-ID: <542371.c5388865692@nixpkgs.nixlore.dev>
In-Reply-To: <542371@nixpkgs.nixlore.dev>
References: <542371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371#issuecomment-5388865692
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you rebase this onto master once https://github.com/NixOS/nixpkgs/pull/555873 is merged and drop the redundant version bump?

Also, this is partly a review note to myself since the refactor commit was cherry-picked from my earlier PR (lol): I think it'd be better to split it into smaller, independently reviewable commits

Right now the module model, build commands, plist generation, asset handling, and install logic all change together, which makes it hard to distinguish structural cleanup from behavior changes
