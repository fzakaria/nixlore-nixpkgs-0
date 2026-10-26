From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: 5.4.1 -> 6.0.1
Date: Mon, 26 Oct 2026 16:24:54 +0000
Message-ID: <577673.c6421257749@nixpkgs.nixlore.dev>
In-Reply-To: <577673@nixpkgs.nixlore.dev>
References: <577673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577673#issuecomment-6421257749
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Since the major-change box is ticked, could you add an rl-2611 entry noting the removed CLI commands and that open-source builds silently turn `obfuscate` into plain OpenVPN (`daemon/migrations.go`)?
> > 
> > 
> > We haven't released NordVPN into stable, so I've left `rl-2611.section.md` alone. If this PR does not merge before the 26.11 release, then that would require updating release notes.
> 
> on 8.00 UTC, they say master would freeze for 26.11. seems this bump would miss next stable release

#567960

> 2026-10-26 Restrict all breaking changes

I don't think *breaking* applies to this package, since it hasn't made it into a stable release yet. We can continue merging into master until the actual "Zokor" release deadline.
