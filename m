From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: 2024-09-23 -> 2024-09-23-unstable-2026-03-20
Date: Sat, 11 Apr 2026 11:33:13 +0000
Message-ID: <507234.c4229348061@nixpkgs.nixlore.dev>
In-Reply-To: <507234@nixpkgs.nixlore.dev>
References: <507234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507234#issuecomment-4229348061
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, the bot won't open a pull request for it, but it'll still show up as an "update" and bother me every time I run `nix-shell maintainers/scripts/update.nix --argstr maintainer OPNA2608` to check for left-behind updates.

Iunno how to instruct `nix-update-script` to do what I'd want, but replacing it with `unstableGitUpdater` should work fine.

P.S.: Retitle the *commit* please, not just the pull request.
