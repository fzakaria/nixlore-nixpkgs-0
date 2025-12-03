From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] COSMIC beta 9
Date: Wed, 03 Dec 2025 18:54:45 +0000
Message-ID: <467552.c3608332570@nixpkgs.nixlore.dev>
In-Reply-To: <467552@nixpkgs.nixlore.dev>
References: <467552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467552#issuecomment-3608332570
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of running the following command, haven't built anything yet. Hence in draft state.
```
$ nix-shell maintainers/scripts/update.nix \
    --argstr skip-prompt true \
    --argstr max-workers 50 \
    --argstr keep-going true \
    --arg predicate '(path: pkg: let lib = import <nixpkgs/lib>; in lib.lists.elem lib.teams.cosmic (pkg.meta.teams or []))'
```
