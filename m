From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval: fail on asserts when generating attrpaths
Date: Thu, 24 Jul 2025 10:30:14 +0000
Message-ID: <426629.c3112934829@nixpkgs.nixlore.dev>
In-Reply-To: <426629@nixpkgs.nixlore.dev>
References: <426629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426629#issuecomment-3112934829
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to trigger CI once more and confirm that no other breakage has been introduced on master.

Given that there have been no objections other than keeping the `AAAAAASomeThingsFailToEvaluate`, I intend to merge this after CI passes.

The related issue still needs more work as pointed out above, but this will ensure that this first part doesn't regress.
