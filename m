From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamvr-linux-fixes: init at 0.1.3
Date: Fri, 27 Mar 2026 23:51:20 +0000
Message-ID: <503456.r4024131147@nixpkgs.nixlore.dev>
In-Reply-To: <503456@nixpkgs.nixlore.dev>
References: <503456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503456#pullrequestreview-4024131147
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

btw I also please you to look at [nixpkgs contributing commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions):
- the commit message of the new added package should be `steamvr-linux-fixes: init at 0.1.3`, see [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions). You did it correctly in the title of the PR.
- a nitpick: the `maintainers: add <handle>` commit should be with the `add` lowercase
- your commits needs to be rebased (you should have a
    `maintainers: add <handle>` and `steamvr-linux-fixes: init at 0.1.3` basically in the end)

also just letting you know: (to me doesn't really matter) also
https://github.com/NixOS/nixpkgs/blob/0dd0b1c99fa91456968be682e0d5dbd3ca86aee0/maintainers/maintainer-list.nix#L32
btw if you prefer to make you handle in the code lowercase you can do it since github usernames are case-insensitive

the code otherwise after @Sigmanificient suggestions looks good
