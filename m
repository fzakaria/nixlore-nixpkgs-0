From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stats: refactor build to data-driven Nix functions
Date: Mon, 24 Aug 2026 13:14:46 +0000
Message-ID: <542371.c5395714622@nixpkgs.nixlore.dev>
In-Reply-To: <542371@nixpkgs.nixlore.dev>
References: <542371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371#issuecomment-5395714622
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@4evy Rebased onto master at aab1f6e3b9fa after #555873 merged. The obsolete version bump and temporary LLD workaround are no longer in the branch.

I split the changes into six commits:

1. `add26bef597c` — binary wrapper
2. `a2b852608606` — preserve/merge upstream application plist
3. `dc807d76127a` — require module config plists
4. `2b0756b5dd8b` — scope IOReport linkage
5. `7c96ad83b54f` — data-driven shared module builder, including Sensors
6. `32f776c9c584` — derive framework names from the module configuration

Each commit passed formatting, `git diff --check`, and an aarch64-darwin Stats build. also passed `nixpkgs-review`
