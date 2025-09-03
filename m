From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: move scripts to separate output
Date: Wed, 03 Sep 2025 19:36:19 +0000
Message-ID: <431959.c3250523691@nixpkgs.nixlore.dev>
In-Reply-To: <431959@nixpkgs.nixlore.dev>
References: <431959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431959#issuecomment-3250523691
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a suspicion... `libintl` is provided by `glibc` on linux, while on darwin it is pulled from `gettext`. Probably the best fix is to just ignore the disallowed requisites on darwin until we have a better solution (likely adding a dedicated `lib` output for `gettext`)
