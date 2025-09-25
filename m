From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Thu, 25 Sep 2025 07:53:29 +0000
Message-ID: <444225.c3332661470@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3332661470
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still ran these commands to merge your changes to this PR too:
```sh
$ gh pr checkout 445695 # Your PR
$ git log -1
commit 35c1c7fa4c666f8836f4338752d7b9d5c958cb92 (HEAD -> duckdb-132-140)
Author: Cameron Smith <cameron.ray.smith@gmail.com>
Date:   Tue Sep 23 14:51:20 2025 -0400

    python3Packages.duckdb: 1.3.2 -> 1.4.0
$ gh pr checkout 444225 # My PR
$ git merge 35c1c7fa4c666f8836f4338752d7b9d5c958cb92
$ git push origin HEAD --force-with-lease
```
