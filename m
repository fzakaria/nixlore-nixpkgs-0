From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-plots: init at 0.8.5
Date: Mon, 30 Mar 2026 21:51:19 +0000
Message-ID: <504949.c4158399359@nixpkgs.nixlore.dev>
In-Reply-To: <504949@nixpkgs.nixlore.dev>
References: <504949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504949#issuecomment-4158399359
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi and thanks for the contribution! Two small things:

1. as per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md, a new package needs a maintainer to get merged to nixpkgs. If you want, you can add yourself as a maintainer, as described here: https://github.com/NixOS/nixpkgs/tree/master/maintainers
2. you currently have two commits in this PR, but the second one is just a fix. In this case convention is to squash the commits into only one and do a force push, so that only one commit will get merged. When you add yourself as a maintainer, however, those are extra commits of course

If you have any questions, feel free to ask! And don't get overwhelmed from the amount of text in the two documents linked above. In essence, only this short section is the relevant one:
> ### How to become a maintainer
>
> We encourage people who care about a package to assign themselves as a maintainer. Commit access to the Nixpkgs repository is not required for that.
>
> In order to do so, add yourself to the [maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix), and then to the desired package's meta.maintainers list, and send a PR with the changes.
>
> If you're adding yourself as a maintainer as part of another PR (in which you become a maintainer of a package, for example), make your change to maintainer-list.nix in a separate commit titled maintainers: add <handle>.
