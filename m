From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: Only build OpenCL stuff on platforms where it works, fix build on ppc64
Date: Sun, 09 Aug 2026 14:13:30 +0000
Message-ID: <456839.c5231957125@nixpkgs.nixlore.dev>
In-Reply-To: <456839@nixpkgs.nixlore.dev>
References: <456839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456839#issuecomment-5231957125
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summarising a discussion from some months ago about this PR in the Exotic Nix Targets room on Matrix: As-is, this is not mergeable. Fixing the underlying issues preventing OpenCL stuff from being compiled would be preferred.

I'll still keep this branch updated, so it can be cherry-picked in case `mesa` ends up in the closures of other stuff, or if someone wants to give BE graphics stuff a try. Maybe some day, this OpenCL stuff will get resolved and we can close this for good. :p
