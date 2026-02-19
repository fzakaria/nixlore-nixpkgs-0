From: "GitMensch" <GitMensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuCOBOL package cleanup
Date: Thu, 19 Feb 2026 16:46:40 +0000
Message-ID: <492075.c3928464895@nixpkgs.nixlore.dev>
In-Reply-To: <492075@nixpkgs.nixlore.dev>
References: <492075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492075#issuecomment-3928464895
X-GitHub-Login: GitMensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I can do that, keeping them only makes sense if the same recipe should conditionally build a VCS version from git/svn.
Depending on the question if that's not supported by other packages (or those are duplicates with a suffix like "nightly" or similar) I'd force-push or make a second commit out of this change.

@techknowlogick Do you see the rest as reasonable?
