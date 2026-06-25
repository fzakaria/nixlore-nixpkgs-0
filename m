From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/fish:_generateCompletions_fails_with_fish_4.8.0_?= =?utf-8?q?=E2=80=94_create=5Fmanpage=5Fcompletions.py_removed_upstream?=
Date: Thu, 25 Jun 2026 02:17:42 +0000
Message-ID: <535122.c4795248021@nixpkgs.nixlore.dev>
In-Reply-To: <535122@nixpkgs.nixlore.dev>
References: <535122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535122#issuecomment-4795248021
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a nixpkgs/nixos bug, it's a home-manager issue, as shown in your screenshot (please use text blocks).

home-manager has its own module scope, so it's helpful to be clear which scope you're in. Both home-manager and nixos have `programs.fish` but they're different scopes.

https://github.com/nix-community/home-manager/pull/9555
