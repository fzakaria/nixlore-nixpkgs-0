From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: config extend
Date: Fri, 25 Jul 2025 18:24:52 +0000
Message-ID: <428153.c3119904384@nixpkgs.nixlore.dev>
In-Reply-To: <428153@nixpkgs.nixlore.dev>
References: <428153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428153#issuecomment-3119904384
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OulipianSummer this is not your fault. I believe these checks run not on the code in your branch, but instead on *your branch if it were merged*.

With the nixfmt 1.0 upgrade, we recently changed our formatting rules, and now we have a bunch of PRs that are green from checks run before the upgrade. For example, your most recent CI failure complained about the formatting of `pkgs/by-name/gi/git-spice/package.nix`, which was just fixed in <https://github.com/NixOS/nixpkgs/pull/428350>.

I believe setting up github's merge queue is our plan to get PRs merged to main without breaking main. Until then, I guess we suffer. Unless there's some way to "expire" all these known stale checks?
