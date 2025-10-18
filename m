From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Sat, 18 Oct 2025 00:26:32 +0000
Message-ID: <452963.r3352415862@nixpkgs.nixlore.dev>
In-Reply-To: <452963@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#pullrequestreview-3352415862
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Taking a look at hydra, `cubicsdr` and `pothos` are failing already, and the other packages failing are dependants. So it's not this PRs fault.

`sdrpp` built fine and also the `--server` mode is working properly! I was planning to open a PR to fix it (following what the current solution does) but was waiting for the other open PRs to be closed. Anyway, your solution looks much more clean, thanks a lot.

However, shouldn't the commit and PR names be `sdrpp: 1.1.0-unstable-2024-01-22 -> 1.2.1-unstable-2025-10-06`, as per [pkgs/README.md#commit-conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions) and [pkgs/README.md#Versioning](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#Versioning)?

Other comments were made on the changes.
