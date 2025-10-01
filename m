From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: temporarily remove broken py-slvs
Date: Wed, 01 Oct 2025 11:27:54 +0000
Message-ID: <447676.c3355885508@nixpkgs.nixlore.dev>
In-Reply-To: <447676@nixpkgs.nixlore.dev>
References: <447676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447676#issuecomment-3355885508
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd switch to the staging-next branch and try to build it?

yes, this is the way.
The issue seems to be the solvespace vendored by py-slvs being incompatible with cmake 4.
I would *prefer* slvs to be built against modern versions instead of some 2022 pinned version, but removing slvs from freecad is a decent enough bandaid fix until then.
