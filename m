From: "ismay-tue" <ismay-tue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: add passwordlessSyncUsers option
Date: Fri, 18 Sep 2026 16:14:17 +0000
Message-ID: <563958.c5732815297@nixpkgs.nixlore.dev>
In-Reply-To: <563958@nixpkgs.nixlore.dev>
References: <563958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563958#issuecomment-5732815297
X-GitHub-Login: ismay-tue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ismay-tue you can pull the branch to a local nixpkgs checkout then point your configs at it. hopefully that makes sense but lmk if you need more specific steps! i'm currently away from my pc running noctalia atm so i can't test in a live session myself.

Thanks. Tested this branch just now on my installation. Works as it should, changes are synced to the greeter without a password prompt when I include my username in passwordlessSyncUsers 👍.

Only thing that stood out to me was that the noctalia docs use `passwordless-sync-users` and in this PR the option is `passwordlessSyncUsers`, but I assume that is just a difference in naming convention between their flake and nixos.
