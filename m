From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc966DebianBinary: Fix download
Date: Fri, 09 Jan 2026 12:39:42 +0000
Message-ID: <478385.c3728749977@nixpkgs.nixlore.dev>
In-Reply-To: <478385@nixpkgs.nixlore.dev>
References: <478385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478385#issuecomment-3728749977
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the snapshots at the second URL only available once they are *not* available anymore at the ports URL?

The snapshots are seemingly made whenever there are changes to the artifacts. There's snapshots where the ghc directory has both 9.6.6-3 and 9.6.6-4, and afew with 9.6.6-4 and various later attempted GHC bumps.

> Or why do we need both?
> 
> Can we just use the archive snapshot all the time instead?

I figured using the "official" download URL that `apt` on a Debian system would use would prolly be better as our primary download URL than to always hit their snapshot servers.

`ftp.ports.debian.org` is also supposedly [multiple servers in more globally distributed locations behind a CDN](https://www.ports.debian.org/mirrors), while `snapshots.debian.org` [seems more Europe-centric in its current hosting locations](https://snapshot.debian.org/).

That was my rationale at least.
