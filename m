From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mucommander: unbreak on darwin
Date: Fri, 04 Dec 2026 08:47:45 +0000
Message-ID: <597343.c7406411853@nixpkgs.nixlore.dev>
In-Reply-To: <597343@nixpkgs.nixlore.dev>
References: <597343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597343#issuecomment-7406411853
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you test pr [#574359](https://github.com/NixOS/nixpkgs/pull/574359) as well? There is a pending version bump for mucommander. And the build.gradle has the related code removed from the master branch already.

@jiegec Thanks for the review!

I tested #574359 (`1.6.2-1`) combined with this PR's Darwin fix on `aarch64-darwin`:
  - `nix-build -A mucommander --option sandbox relaxed`: passed
  - Local `nixpkgs-review --option sandbox relaxed`: passed (1/1 built)
  - Smoke-tested `mucommander --version` (`1.6.2`) and `mucommander --help`

Either PR can go in first and the other just needs a rebase, and I'm happy to wait for #574359 and rebase afterward.
