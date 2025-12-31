From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librewolf-bin-unwrapped: adopt, bump
Date: Wed, 31 Dec 2025 22:04:11 +0000
Message-ID: <475582.c3702957320@nixpkgs.nixlore.dev>
In-Reply-To: <475582@nixpkgs.nixlore.dev>
References: <475582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475582#issuecomment-3702957320
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is already in nixpkgs. So rather than going back and forth, how about merging the PR and actually bringing the package up to date AND adding new maintainers? This PR is an objective improvement security-wise. Once this is merged, as I said 3 times now, I and @NotAShelf can handle automatic updates via the merge-bot. (And frankly even committers cannot commit to anything, as this is a volunteer project.) We're going in circles over an objective improvement over the status quo - ship an outdated browser vs ship an updated and maintained browser. It's also not a from-source build, so there are no patches and whatnot to juggle besides essentially pure version bumps from a security perspective.
