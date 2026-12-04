From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 26.11.0 -> 26.12.0
Date: Fri, 04 Dec 2026 03:11:09 +0000
Message-ID: <597259.c7399783719@nixpkgs.nixlore.dev>
In-Reply-To: <597259@nixpkgs.nixlore.dev>
References: <597259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597259#issuecomment-7399783719
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests use container tests which require uid-range and yes the experimental feature. https://github.com/NixOS/nixpkgs/blob/b9114e674ba25459f5bf7f6f7d2db5afc30faccb/nixos/tests/actual.nix#L6

Effectively it allows user namespacing and is enabled on hydra as well. https://hydra.nixos.org/job/nixos/unstable/nixos.tests.actual.x86_64-linux
