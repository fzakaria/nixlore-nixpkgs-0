From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: 2024-09-23 -> 2024-09-23-unstable-2026-03-20
Date: Sat, 11 Apr 2026 19:49:13 +0000
Message-ID: <507234.c4230074224@nixpkgs.nixlore.dev>
In-Reply-To: <507234@nixpkgs.nixlore.dev>
References: <507234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507234#issuecomment-4230074224
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, the bot won't open a pull request for it, but it'll still show up as an "update" and bother me every time I run `nix-shell maintainers/scripts/update.nix --argstr maintainer OPNA2608` to check for left-behind updates.

Got it.

> Iunno how to instruct `nix-update-script` to do what I'd want, but replacing it with `unstableGitUpdater` should work fine.

Same for me. Looks like I can do custom version comparison but it's complicated and seems overkill.

> P.S.: Retitle the _commit_ please, not just the pull request.

Don't worry! I just want to do the change with the updater fix to minimize noise.
