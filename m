From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Do we still want to recommend the NUR?
Date: Thu, 27 Nov 2025 02:31:49 +0000
Message-ID: <465472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465472
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The contribution guidelines recommend adding your package to the NUR if it doesn't fit in with nixpkgs:
https://github.com/NixOS/nixpkgs/blob/c89372cb693c90e5fa3aebfa9d1b81e9b340f140/pkgs/README.md?plain=1#L78

No ill will to the NUR maintainers - but are we sure this still makes sense to recommend? I find that the NUR is increasingly unused in favor of vendoring specific dependencies through flakes/npins. When I do see people using the NUR, it's only used to get access to [firefox-addons](https://gitlab.com/rycee/nur-expressions/) (which you can vendor yourself anyways).

I think it would be sane to change the line to:
```
Luckily it's pretty easy to maintain your own package set with Nix, which others can vendor from your repository.
```

(I'd like to add a link on ***vendor***, but don't know what I would link to. Flake docs are the obvious answer, but given their experimental status, I don't want to push them as the only option here. Could link to flake docs AND something like npins...)

Also note that there was a [PR](https://github.com/NixOS/nixpkgs/pull/418943) which had a similar goal to this issue - but it got bikeshedded and merge conflicted. Hoping I can get this through without all the hullabaloo.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465472
