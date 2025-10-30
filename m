From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: VM agent isn't currently running (>= 6.17) [incus-agent is not longer available]
Date: Thu, 30 Oct 2025 21:46:28 +0000
Message-ID: <457018.c3470389063@nixpkgs.nixlore.dev>
In-Reply-To: <457018@nixpkgs.nixlore.dev>
References: <457018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457018#issuecomment-3470389063
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could do a better job of back porting non LTS releases, but I’ve let that slip. It’s time consuming to validate a release, they come out monthly, and I’d rather it get stale than risk breaking because something was different in stable. 

If it matters to you, you could cherry pick all the backport commits and open a PR. I’d probably skip the agent split PR and just focus on version bumps.
