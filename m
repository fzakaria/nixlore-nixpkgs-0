From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Wed, 24 Jun 2026 23:41:03 +0000
Message-ID: <532943.c4794543360@nixpkgs.nixlore.dev>
In-Reply-To: <532943@nixpkgs.nixlore.dev>
References: <532943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4794543360
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> 1. Setting `env` only applies to *this* build and test; it's not propagated to the dependents. Anyone depending on the broken packages will will have to set it for themselves.

Precisely. That's why a drew a distinction between test-only usage (e.g. the test harness uses the feature) and production code usage (i.e. runtime code, used outside of our building/test).

> 2. The `mlflow` core code is generating the error. (Hence the upstream bug)

Aren't mflow the ones deprecating the feature? So the error is intentional, not a bug.
