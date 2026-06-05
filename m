From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/prepare: qualify recommendation to retarget from nixos-*
Date: Fri, 05 Jun 2026 13:07:44 +0000
Message-ID: <528319.c4631805161@nixpkgs.nixlore.dev>
In-Reply-To: <528319@nixpkgs.nixlore.dev>
References: <528319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528319#issuecomment-4631805161
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently the script unconditionally recommends that the PR be retargeted against stable

That's not the intended behaviour. The condition ``correctBranch = stable ? `release-${version}` : 'master'`` is supposed to handle that.

Are you saying that that is not working? If so, we should fix it, not remove it.
