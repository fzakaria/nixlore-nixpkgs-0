From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plotly: disable Darwin test that needs osascript
Date: Wed, 29 Oct 2025 22:22:45 +0000
Message-ID: <455368.c3464480751@nixpkgs.nixlore.dev>
In-Reply-To: <455368@nixpkgs.nixlore.dev>
References: <455368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455368#issuecomment-3464480751
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cameronraysmith this PR only disables a broken test; it doesn't apply a version bump. A `nixpkgs-review` would detect pre-existing issues in other packages, not ones brought on by this change.

I'm running the review locally to identify packages that may need attention, but they're independent from this PR.
