From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klayout: 0.30.10 -> 0.30.12
Date: Fri, 28 Aug 2026 14:56:27 +0000
Message-ID: <557079.c5454069110@nixpkgs.nixlore.dev>
In-Reply-To: <557079@nixpkgs.nixlore.dev>
References: <557079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557079#issuecomment-5454069110
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `python313Packages.kfactory` and `python313Packages.gdsfactory` failures in the nixpkgs-review report above are unrelated to this klayout bump — they're caused by a pre-existing `typer` version constraint mismatch (`kfactory` requires `typer<0.25,>=0.21.1`, but nixpkgs pins `typer` at `0.25.1`). That's now fixed in #557367 (merged), so this report is stale on that point and the bump should build clean on the next CI pass.
