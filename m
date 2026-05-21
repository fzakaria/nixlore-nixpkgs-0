From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tpm2-pytss: fix build with cryptography 47
Date: Thu, 21 May 2026 17:58:45 +0000
Message-ID: <522374.c4511097128@nixpkgs.nixlore.dev>
In-Reply-To: <522374@nixpkgs.nixlore.dev>
References: <522374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522374#issuecomment-4511097128
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's fetching the patch from the commit, which has been merged to master already. I think even if they delete the PR branch it will still be there.

No it merged squashed with other commits. The particular commit we are interested in is not reachable from main/master. Hence my concerns, I don’t know the GC policy of GitHub or how they define their roots.
