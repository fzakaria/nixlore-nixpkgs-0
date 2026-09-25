From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] matrix-tuwunel: 1.9.1 -> 1.9.2
Date: Fri, 25 Sep 2026 06:35:26 +0000
Message-ID: <566224.c5828023760@nixpkgs.nixlore.dev>
In-Reply-To: <566224@nixpkgs.nixlore.dev>
References: <566224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566224#issuecomment-5828023760
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that commit is too complicated for us to consider using it as a patch.  As in, I think it's fine for us to patch a source in some simple way to fix a compilation bug, but I wouldn't want to backport a commit that changes the semantics of something deep in the bowels of tuwunel.

Honestly, I'd rather wait for 1.9.3.  Given the recent release cadence, that's probably a week away.
