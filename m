From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/stage: assert no by-name overwrites
Date: Fri, 24 Oct 2025 10:33:45 +0000
Message-ID: <454525.c3442426140@nixpkgs.nixlore.dev>
In-Reply-To: <454525@nixpkgs.nixlore.dev>
References: <454525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454525#issuecomment-3442426140
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need to, no.

It may be _slightly_ helpful if someone has an editor that struggles searching through long files but is ok at jumping to a specific line, however I agree that's not really a strong justification for adding the additional code.

The only other scenario I can see it helping with, is a package with a very generic name that is hard to grep for. Again, kinda contrived.

Hopefully, once we've done the initial cleanup in https://github.com/NixOS/nixpkgs/pull/453948, people will only see the error when they add a new package to `all-packages.nix`, or duplicate a package elsewhere, so it will usually be obvious from their diff where the issue is.

That said, I usually default to putting as much info as practical into errors and warnings, so that they can be as useful as possible.
