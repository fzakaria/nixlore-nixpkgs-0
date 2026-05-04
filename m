From: "tophcodes" <tophcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses.commons-clause: mark as redistributable
Date: Mon, 04 May 2026 16:07:55 +0000
Message-ID: <516411.c4372565138@nixpkgs.nixlore.dev>
In-Reply-To: <516411@nixpkgs.nixlore.dev>
References: <516411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516411#issuecomment-4372565138
X-GitHub-Login: tophcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I see it is that, as you mentioned, redistribution for payment is allowed _if it's part of a larger offering_ and not a substantial part of the value of that offering.

For binary caches specifically, this would mean that a paid binary cache that _only_ (or mainly) redistributed software under this license would indeed not be permitted. However, since the value of a binary cache typically comes from the set of packages rather than any single one, this would not fall under the license's restrictions.

Given that https://github.com/NixOS/nixpkgs/blob/880356eefb54c0ad59c821ce2156db89ecb07487/pkgs/top-level/release-unfree-redistributable.nix provides a Jobset for these packages, I assumed that enabling this kind of use case was the primary intention behind the `unfree`/`redistributable` classification.

---

**edit**: I've just had a look at [`lib.licenses.unfreeRedistributable`](https://nixos.org/manual/nixpkgs/stable/#lib.licenses.unfreeredistributable-unfree-redistributable) and would probably concede this point.

If the distinction is primarily about providing clear legal guarantees for downstream users and maintainers, then the very fact that this even has to be argued, already indicates that it does not meet the bar for being on the same level as `lib.licenses.unfreeRedistributable` in terms of unambiguous redistribution rights.
