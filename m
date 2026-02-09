From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vikunja, vikunja-desktop: 1.0.0 -> 1.1.0
Date: Mon, 09 Feb 2026 15:16:28 +0000
Message-ID: <488745.rc2783208605@nixpkgs.nixlore.dev>
In-Reply-To: <488745.rc2783096837@nixpkgs.nixlore.dev>
References: <488745@nixpkgs.nixlore.dev> <488745.rc2783096837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488745#discussion_r2783208605
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/update.sh b/pkgs/by-name/vi/vikunja-desktop/update.sh

Correct, unstableGitUpdater tries to bump based on commits on a branch. Which isn't actually what we want here any longer, since the desktop is now versioned and is in your releases. Often `nix-update-script` is the easiest and least custom coding option, if the package works with it, which the desktop package does.
