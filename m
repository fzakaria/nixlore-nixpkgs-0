From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: 12.5.0 -> 12.5.2
Date: Tue, 13 Jan 2026 18:20:55 +0000
Message-ID: <479610.c3745744458@nixpkgs.nixlore.dev>
In-Reply-To: <479610@nixpkgs.nixlore.dev>
References: <479610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479610#issuecomment-3745744458
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix build -f . forgejo-runner.tests --argstr system aarch64-linux --print-out-paths
/nix/store/qcdbx1knlzibnbbmv9pd211np9nqw556-vm-test-run-forgejo-sqlite3
/nix/store/minxxb4czgh875c4ycc12lmajnza08l8-vm-test-run-forgejo-sqlite3
