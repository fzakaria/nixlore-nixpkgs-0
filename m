From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval: fail on asserts when generating attrpaths
Date: Tue, 22 Jul 2025 08:20:31 +0000
Message-ID: <426629.c3101604154@nixpkgs.nixlore.dev>
In-Reply-To: <426629@nixpkgs.nixlore.dev>
References: <426629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426629#issuecomment-3101604154
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we'll need to backport most of these related PRs (which I think will be easy and fine) in order to backport the CI enablement.

Backported all merged PRs and added respective labels to the remaining ones as well. Also looked into failures present only on release-25.05 and found a few that I opened PRs / other backports for.
