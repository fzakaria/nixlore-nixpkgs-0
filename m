From: "mihem" <mihem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.116 -> 1.118.1
Date: Tue, 05 May 2026 14:18:38 +0000
Message-ID: <516615.c4380168281@nixpkgs.nixlore.dev>
In-Reply-To: <516615@nixpkgs.nixlore.dev>
References: <516615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516615#issuecomment-4380168281
X-GitHub-Login: mihem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oenu Thanks for your review.

Oh yep, will change this when I am back from work (in a few hours).

I did this manually, changing versions, getting the rev from the official site, using nix store prefetch for each architecture for the hash.

Yes, I wondered why the automatic update script failed.
Sorry, pretty new to nix, where is this update script, how can we debug what went wrong. 
Since vscode updates every week or so, it would be nice if the automatic script would work. I was also suprised that there was no PR for 1.117 1.118 or 1.118.1 so far., I though vscode was widely used.
