From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.49.2 -> 0.50.0
Date: Sat, 07 Nov 2026 20:39:56 +0000
Message-ID: <582788.c6712740698@nixpkgs.nixlore.dev>
In-Reply-To: <582788@nixpkgs.nixlore.dev>
References: <582788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582788#issuecomment-6712740698
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have normalization on for your nix build dataset? I've found issues with zfs normalization, especially in test suites, and have stopped enabling it at all. You can also just mount a new dataset to the build dir with no normalization (since it can't be changed after creation).
