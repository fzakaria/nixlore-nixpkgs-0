From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] zellij: 0.43.1 -> 0.44.0
Date: Thu, 23 Apr 2026 11:36:25 +0000
Message-ID: <511674.c4304036896@nixpkgs.nixlore.dev>
In-Reply-To: <511674@nixpkgs.nixlore.dev>
References: <511674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511674#issuecomment-4304036896
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I am also not too familiar with the release guidelines for NixOS

IMHO (don't quote me on that for _official_ stuff though), "small" tools like zellij are okay to update all the time. Especially since zellij is in `0.y.z`-land, which means - according to semver - it is not stable anyways :laughing: 

> [...] backported [...]

I think for the case of zellij, it should be backported. But maybe that's only me haha

> In any case, what happened here should not have happened 

Yes, but no damage done, the revert went through pretty fast I guess. Either way thanks for contributing! Mistakes happen, keep up the good work!

:heart:
