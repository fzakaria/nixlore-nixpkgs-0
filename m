From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] superTuxKart: 1.4 -> 1.5
Date: Mon, 27 Oct 2025 16:55:16 +0000
Message-ID: <455861.r3384531623@nixpkgs.nixlore.dev>
In-Reply-To: <455861@nixpkgs.nixlore.dev>
References: <455861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455861#pullrequestreview-3384531623
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce/pkgs#package-updates

##### Reviewed points

Done after rebasing the branch onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce):

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86_64-linux*
- [x] executables tested on *x86_64-linux*
- [x] any change of upstream are verified (*none*)
- [x] the motives for any special packaging choices are documented (*none*)
- [x] all depending packages build  (*see below*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed (*none*)
- [x] patches that are remotely available are fetched rather than vendored (*none*)
- [x] I raced through "Hacienca" ... and won!

##### Possible improvements

- The author names in the commits are apparently not consistent (~~"Miche"~~ "Michi" vs. "SchweGELBin").  Is that intended?
- `gpl3Plus` license also applies to the "old" version 1.4.  So it would be more correct to move that commit to the base of the branch.  Then it is documented that the license change is a fix in nixpkgs and not a consequence of the version update.
- The `longDescription` (in particular "Our aim...") reads like it was copied from another web page.  I don't expect that being a problem (but I am not a lawyer).  It would be good to cite the source in the commit message.  And we might rephrase it so it is written more from the nixpkgs perspective.

But I don't see any of those poits as an obstacle to get the pull request merged.

#### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `e9fe48e2fec353986b4a6ccfe92f70b3fad84f7f`

---
##### `x86_64-linux`

  :white_check_mark: 1 package built:

- superTuxKart

---

Edit: Fixed typo in hint about commit author names.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
