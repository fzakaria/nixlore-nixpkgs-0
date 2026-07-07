From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/version.nix: Do not define IMAGE_VERSION
Date: Tue, 07 Jul 2026 11:51:48 +0000
Message-ID: <518546.rc3536157927@nixpkgs.nixlore.dev>
In-Reply-To: <518546.patch.50d23737925b@nixpkgs.nixlore.dev>
References: <518546@nixpkgs.nixlore.dev> <518546.patch.50d23737925b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518546#discussion_r3536157927
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/biome/package.nix b/pkgs/by-name/bi/biome/package.nix

Your PR diff includes 15 commits unrelated to your PR, presumably commits from `master` that aren't yet in `staging`.

Please follow the bot's [instructions](https://github.com/NixOS/nixpkgs/pull/518546#pullrequestreview-4644539499) to rebase on your _target branch_ instead of basing on master.

Also, as per:

> Please [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to [the right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions) (probably `staging-nixos`).

You should probably be targeting `staging-nixos` _not_ `staging` in this case.
