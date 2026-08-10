From: "Compile-Time" <Compile-Time@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxbox: 3.1.6 -> 3.2.0
Date: Mon, 10 Aug 2026 20:10:45 +0000
Message-ID: <547727.c5245408601@nixpkgs.nixlore.dev>
In-Reply-To: <547727@nixpkgs.nixlore.dev>
References: <547727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547727#issuecomment-5245408601
X-GitHub-Login: Compile-Time
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShowhyT if you want, you can also add yourself to the maintainers field of the package.

https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers
> A list of the maintainers of this Nix expression. Maintainers are defined in [nixpkgs/maintainers/maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix). There is no restriction to becoming a maintainer, just add yourself to that list in a separate commit titled “maintainers: add alice” in the same pull request, and reference maintainers with maintainers = with lib.maintainers; [ alice bob ].

I'll wait on your feedback regarding this before attempting a merge with the merge bot.
