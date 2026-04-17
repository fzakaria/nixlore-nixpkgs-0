From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] happy-coder: migrate to monorepo source
Date: Fri, 17 Apr 2026 19:14:21 +0000
Message-ID: <492656.c4270640882@nixpkgs.nixlore.dev>
In-Reply-To: <492656@nixpkgs.nixlore.dev>
References: <492656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492656#issuecomment-4270640882
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased this branch onto current `master` and updated `happy-coder` to track the current upstream monorepo after the recent `pnpm` migration.

Validation on the updated branch:
- `nix-build -A happy-coder --no-out-link`
- verified the packaged tool archives are unpacked during the build
