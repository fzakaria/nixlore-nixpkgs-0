From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: arrow 19 compilation fix with protobuf 30; snappy: restore of RTTI patch
Date: Sun, 27 Jul 2025 08:22:13 +0000
Message-ID: <427905.c3124226477@nixpkgs.nixlore.dev>
In-Reply-To: <427905@nixpkgs.nixlore.dev>
References: <427905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427905#issuecomment-3124226477
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi seems I can't request a review since you're not a member of the GitHub group, so I'll ping you directly; could you please just give a nod on whether or not the comment in this version is sufficient information to convey the importance of the patch, and also to provide clear enough instructions to keep it updated in the future (the site feels a bit tedious to navigate on if you're looking for the current rev IMHO)?

@nh2 if you could have a glance at the PR in its current state, and double check the Ceph side of things that'd be great.

If both of you approve the PR I think we can merge it given that it targets *staging* anyway, so we'll see any failures on upstream Hydra, and we can fix those using commits to *staging-next* to avoid extra cycles and get that merged into *master* soon (enough).
