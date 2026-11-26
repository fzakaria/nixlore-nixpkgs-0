From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.majutsu: 0.6.0-unstable-2026-10-29 -> 0.7.0-unstable-2026-11-17
Date: Thu, 26 Nov 2026 13:24:16 +0000
Message-ID: <593369.c7193303925@nixpkgs.nixlore.dev>
In-Reply-To: <593369@nixpkgs.nixlore.dev>
References: <593369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593369#issuecomment-7193303925
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unsuccessfully trying to run `nixpkgs-review pr 593369`, getting this:
> 
> ```
> -> Fetching eval results from GitHub actions
> ...Results are not (yet) available. Retrying in 10s
> . (and so on...)
> ```
> 
> even though the PR has been available for 12 hours at this point, and the automated tests have run.

FYI, `--eval local` should work around it.
