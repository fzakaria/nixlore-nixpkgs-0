From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: document write permissions
Date: Wed, 04 Mar 2026 10:31:53 +0000
Message-ID: <496418.c3996645020@nixpkgs.nixlore.dev>
In-Reply-To: <496418@nixpkgs.nixlore.dev>
References: <496418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496418#issuecomment-3996645020
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I used [zizmor's `undocumented-permissions` rule](https://docs.zizmor.sh/audits/#undocumented-permissions) to discover and fix the rest.

If this is something we want to enforce, it'd be great to add that to our treefmt config:
https://github.com/NixOS/nixpkgs/blob/cf8f3cbb7d0e18335cfed9dfb44ae2f2024acb33/ci/default.nix#L153

I don't see any "config" options [documented](https://flake.parts/options/treefmt-nix#opt-perSystem.treefmt.programs.zizmor.enable) by treefmt-nix, so we'll probably need to use `settings.formatter.zizmor.options` to pass CLI options.
