From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-api-core: add sarahec as maintainer
Date: Wed, 20 Aug 2025 17:04:17 +0000
Message-ID: <434505.c3207302004@nixpkgs.nixlore.dev>
In-Reply-To: <434505@nixpkgs.nixlore.dev>
References: <434505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434505#issuecomment-3207302004
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Strange. Since this feature branch is on your fork you should be able to force push to it. If you get an error please post it here so we can make the CI team aware of this possibly new behavior.
> 
> The problem is I can't fetch the version with the merge conflict in it so there's nothing for me to edit.

The fix was for me to switch this back to `master`, rebase the PR locally (onto `staging`), fix conflicts, then push and reset this to `staging`.
