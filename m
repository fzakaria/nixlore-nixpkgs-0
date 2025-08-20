From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [25.05] ci/treefmt: add biome
Date: Wed, 20 Aug 2025 14:40:14 +0000
Message-ID: <435283.c3206705391@nixpkgs.nixlore.dev>
In-Reply-To: <435283@nixpkgs.nixlore.dev>
References: <435283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435283#issuecomment-3206705391
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The codeowners job fails because of this:

```
Team "@NixOS/nix-team" does not exist in organization "NixOS" or has no access to repository "nixpkgs"
```

@NixOS/org @NixOS/nix-team all PRs are failing like this right now. Did anyone make any changes to that team? If these changes were intended, we'll need to remove the nix-team from the codeowners file.

Edit: I see that the nixpkgs repo is not listed at https://github.com/orgs/NixOS/teams/nix-team/repositories anymore. IIUC, it must have been there before, just like all other teams that want to be code owners in nixpkgs. This was probably removed recently.

Edit2: https://github.com/NixOS/org/issues/152
