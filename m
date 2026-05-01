From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.151.0 -> 1.152.0
Date: Fri, 01 May 2026 11:54:07 +0000
Message-ID: <514546.r4211028019@nixpkgs.nixlore.dev>
In-Reply-To: <514546@nixpkgs.nixlore.dev>
References: <514546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514546#pullrequestreview-4211028019
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, will merge in a few hours.

> Is this release note worthy? https://github.com/element-hq/synapse/blob/develop/docs/upgrade.md#upgrading-to-v11520

I guess it's noteworthy in the unstable announcement. However, for packages where we have no choice other than regularly backporting full releases people will have to watch out anyways when using advanced configurations that aren't fully covered by the module (which I'd argue is the case here) and I don't expect the vast majority of people to diff release notes when updating a stable channel, so I'm not sure if this actually helps.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
