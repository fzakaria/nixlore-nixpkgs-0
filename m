From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune: 3.20.2 -> 3.21.0
Date: Wed, 14 Jan 2026 17:12:50 +0000
Message-ID: <479470.c3750639119@nixpkgs.nixlore.dev>
In-Reply-To: <479470@nixpkgs.nixlore.dev>
References: <479470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479470#issuecomment-3750639119
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is happening because there's a `dune` package from by-name, and a separate alias to `dune_3` in all-packages. I opened https://github.com/nix-community/nixpkgs-update/pull/509 to skip this one.
