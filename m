From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maintainers/teams: document evolution and split of cuda team
Date: Sat, 07 Nov 2026 03:31:26 +0000
Message-ID: <583373.r5809808523@nixpkgs.nixlore.dev>
In-Reply-To: <583373@nixpkgs.nixlore.dev>
References: <583373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373#pullrequestreview-5809808523
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@SomeoneSerge: the effect of this PR as it's currently written is to make *all* of the members of @NixOS/cuda-maintainers no longer Nixpkgs maintainers of all the packages currently assigned to `lib.teams.cuda`. I don't know how intentional that is; you mention a treewide replacement, and maybe your plan is to add that to the PR once/if there's agreement on the name change.

I think it'd be good to say explicitly if that's the plan — apologies if you believe you already did so and I just haven't understood.

Whether that's the plan or not, the PR definitely isn't mergeable as-is. Maybe mark it as draft? (If it isn't the plan, and this PR is actually intended to strip a bunch of other people of their maintainer position, I have to agree with Tom and Philip that this is disruptive. My initial assumption is that that isn't how you're trying to play this, though.)

@NixOS/cuda-maintainers: Serge claims that the following is something you and he agree on:

> we have spent the year working on _competing_ projects and _competing_ missions, which _were_ incompatible and damaging each other, and that there was no way to reconcile our competing missions

Is that true from your point of view as well? If so, how would you describe those competing missions? (I don't know anything about what your team has historically done; please have patience with me.)
