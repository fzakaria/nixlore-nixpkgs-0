From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request/Suggestion/RFC: `meta.antiFeatures`
Date: Mon, 06 Jul 2026 10:03:18 +0000
Message-ID: <538734.c4891512919@nixpkgs.nixlore.dev>
In-Reply-To: <538734@nixpkgs.nixlore.dev>
References: <538734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538734#issuecomment-4891512919
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One category of things that I guess it's possible someone might want to package that I would otherwise have to disallow is malware. I'd like a way for people to mark derivations as containing malware; this seems like a good mechanism to do that.

With perhaps the exception of automated package sets, (i.e. `haskellPackages.Fortnite-Hack-Cheats-Free-V-Bucks-Generator`) we shouldn't have anything even remotely resembling malware in-tree. No sane committer would merge something known to be harmful, and we have been known to remove packages with questionable upstreams in the past. (i.e. `multimc`)
