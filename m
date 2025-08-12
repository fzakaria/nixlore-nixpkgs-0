From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.05] xen: 4.19.3-unstable-2025-07-09 -> 4.19.3
Date: Tue, 12 Aug 2025 23:50:26 +0000
Message-ID: <431344.c3181551150@nixpkgs.nixlore.dev>
In-Reply-To: <431344@nixpkgs.nixlore.dev>
References: <431344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431344#issuecomment-3181551150
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As you're regularly making changes to release-25.05 that are not backports, would a way to disable this check help you / annoy you less?
> 
> I'm thinking of adding something to the commit message that immediately indicates that this commit is not a cherry-pick *on purpose*. This would still allow us to catch all these who accidentally target the wrong branch or cherry-pick without `-x`, but allow you to add the right piece of information immediately when creating the commit.
> 
> It should be something that would also be visible to the reviewer immediately.

I'm rarely looking at commit descriptions. Maybe a `4.workflow: change-exclusive-to-stable` label is more visible and would also skip the bot from checking the PR?
