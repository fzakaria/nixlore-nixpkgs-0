From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-gamble: 2.14.2 -> 2.14.4
Date: Sun, 14 Jun 2026 17:17:41 +0000
Message-ID: <523453.c4702478374@nixpkgs.nixlore.dev>
In-Reply-To: <523453@nixpkgs.nixlore.dev>
References: <523453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523453#issuecomment-4702478374
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-gamble's tag has changed from `version/X.Y.Z` to `vX.Y.Z`

So i changed the pattern then i ran

```sh
nix-update --use-update-script --version 2.14.4 --format --commit --shell git-gamble
```

And i checked with

```sh
which git-gamble
/nix/store/irhnrzpypvjx1r5vpg2wgsz8mhvlaslf-git-gamble-2.14.4/bin/git-gamble

/nix/store/irhnrzpypvjx1r5vpg2wgsz8mhvlaslf-git-gamble-2.14.4/bin/git-gamble --version
git-gamble 2.14.4
```

I also rebased
