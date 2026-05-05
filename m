From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Tue, 05 May 2026 14:31:24 +0000
Message-ID: <508784.r4228977955@nixpkgs.nixlore.dev>
In-Reply-To: <508784@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#pullrequestreview-4228977955
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I approved before I realized the hashes changed, sorry.
The logs are:

```
error: hash mismatch in fixed-output derivation '/nix/store/bsnwl1dggga03kvd3704vwy6cjzywzi9-agent.tar.gz.drv':
         specified: sha256-jBRiBW/rlaayvjSR7v991/46dj1IhIl0Ylgrp24HyVM=
            got:    sha256-aNbAGeDBICDYigVjPgNTivAearFA6CJ9Oi32M9wQbf4=
error: Cannot build '/nix/store/dd86zjshs6fww3y3cx82jgbvmvpsn458-dashboard-v3-add.patch.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/07bib71fqq8iaf19fcgpikmviyblfkd7-dashboard-v3-add.patch
error: Cannot build '/nix/store/fqbkkvf4ykfvz9y0fh3dlq0ffj73vcvi-netdata-2.10.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8kga98vy544is1sbbapdkkc0pcfa3pq7-netdata-2.10.3
error: Cannot build '/nix/store/qynvr6wm09imypgbfzmndljqmmwl4m5g-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3qmchqgwga4wj8xc6s19r4qwzxcqilsv-review-shell

```
