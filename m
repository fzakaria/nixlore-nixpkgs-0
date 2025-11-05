From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] getdp: 3.6.0 -> 3.6.0-unstable-2025-10-25, gmsh: 4.14.0 -> 4.15.0, adopt
Date: Wed, 05 Nov 2025 09:34:32 +0000
Message-ID: <458308.c3490157023@nixpkgs.nixlore.dev>
In-Reply-To: <458308@nixpkgs.nixlore.dev>
References: <458308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458308#issuecomment-3490157023
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding versioning

What i am saying is:
We *should* use the 4.0.0 development sources. However, because 4.0.0 has no tagged release, we *must* declare them as `3.6.0-unstable-...` even if the source tree itself says it is 4.0.0. Unstable version strings use the most recent released tag as a base. This is because `4.0.0-unstable-...` -> `4.0.0` later would be considered a downgrade, versioning should ideally be linear (barring well-founded reverts and rollbacks).

So the source revision you are fetching is good, just the version declaration needs to *say* `3.6.0-unstable-...`
