From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scotch: 7.0.9 -> 7.0.10
Date: Wed, 01 Oct 2025 09:37:09 +0000
Message-ID: <447645.c3355517054@nixpkgs.nixlore.dev>
In-Reply-To: <447645@nixpkgs.nixlore.dev>
References: <447645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447645#issuecomment-3355517054
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Musl is fixed since upstream https://gitlab.inria.fr/scotch/scotch/-/commit/6721dcde654fa549008b687629bbbea0c8fb2f46 (basically the patch i proposed in https://github.com/NixOS/nixpkgs/pull/431612, which i now upstreamed). We should add it to tests so we can quickly spot regressions.
- The update script allows us to not rely on repology.
- It makes little sense to update the comment regarding tests, ideally we keep the knowledge *since when* it was broken - testing it is still broken is trivial and there are no shortcuts
