From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: reenable Hydra build
Date: Fri, 05 Jun 2026 20:37:14 +0000
Message-ID: <528135.c4635345955@nixpkgs.nixlore.dev>
In-Reply-To: <528135@nixpkgs.nixlore.dev>
References: <528135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528135#issuecomment-4635345955
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and we can continue discussion in the other PR now.

Speaking in general: \
Even if there _wasn't_ another PR, if a PR shouldn't be merged, then drafting or closing it is appropriate. There's nothing to say discussion can't happen on a closed PR, if that happens to be the most appropriate place.

This PR specifically: \
I've left this open for `nh` maintainers to judge whether they want their wrapper built by hydra or not; I _imagine_ it has a negligable performance cost for hydra, and the main benefits they thought they were getting are [already provided](https://github.com/NixOS/nixpkgs/blob/b10396a109aa18102ffc2dc611fdab658656af79/pkgs/build-support/trivial-builders/default.nix#L546-L547) by `symlinkJoin` out of the box.

That said, IMO closing and pushing for improvements in nix-index is probably the best direction, but there's no rush to close this yet.
