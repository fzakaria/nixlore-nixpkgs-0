From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sat, 20 Dec 2025 23:45:25 +0000
Message-ID: <472353.c3678213369@nixpkgs.nixlore.dev>
In-Reply-To: <472353@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#issuecomment-3678213369
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have tried running `nixpkgs-review`, but it seems to kill my tmux terminal pane before showing any kind of useful output. I can debug & rerun it if needed for this PR.

nixpkgs-review builds all packages that were "changed" by a PR. You can view what was added, removed, and changed in the "eval summary" [CI results](https://github.com/NixOS/nixpkgs/actions/runs/20387583913?pr=472353). In this case:

1. [nixos-install-tools](https://search.nixos.org/packages?channel=unstable&show=nixos-install-tools&from=0&size=50&sort=relevance&type=packages&query=nixos-install-tools)
2. [tests.nixos-functions.nixos-test](https://search.nixos.org/packages?channel=unstable&show=tests.nixos-functions.nixos-test&from=0&size=50&sort=relevance&type=packages&query=tests.nixos-functions.nixos-test)

I don't think running nixpkgs-review adds any value in this case.
