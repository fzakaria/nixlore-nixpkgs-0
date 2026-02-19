From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-server: 6.15.0 -> 6.17.0
Date: Thu, 19 Feb 2026 23:00:28 +0000
Message-ID: <469865.rc2830565896@nixpkgs.nixlore.dev>
In-Reply-To: <469865.rc2830358822@nixpkgs.nixlore.dev>
References: <469865@nixpkgs.nixlore.dev> <469865.rc2830358822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469865#discussion_r2830565896
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix

Sure and I normally do, but if you'd look through the conversion, you'd see I had trouble with branch off from a nixpgs version from early December which was incompatible with finalAttrs (the functor thing), so I would have had to merge a hole lot of stuff into my branch, which when I did last time, nuked the CI. I'm happy for any tip to avoid that. Only thing I can think of is: switch to master, pull, make a new branch, rebase my changes onto it, delete the old, rename the new, force puss the new. Which seems rather clonky for such a small change.
