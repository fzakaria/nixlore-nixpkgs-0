From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] squid: 7.0.1 -> 7.1
Date: Sat, 04 Oct 2025 23:39:48 +0000
Message-ID: <448675.c3368605972@nixpkgs.nixlore.dev>
In-Reply-To: <448675@nixpkgs.nixlore.dev>
References: <448675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448675#issuecomment-3368605972
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I'm overlooking something but is including [9def155](https://github.com/NixOS/nixpkgs/commit/9def1558936ad1d84408cb74bcc45f034fdc25dc) required?
> 
> The version bump removed the explicit `installPhase` so this seems unnecessary.

Removing that commit wouldn't result in a change to the package file, for the reason you say. However, it would result in (1) a merge conflict for me to resolve manually, and (2) a cherry-pick warning from the CI.

These are not insurmountable hurdles, of course, but I'd still rather keep it.
