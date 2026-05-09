From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llama-cpp: upstream and nixpkgs repo inconsistencies
Date: Sat, 09 May 2026 14:11:57 +0000
Message-ID: <518404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518404
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There can be sometimes pretty major inconsistencies with our nixpkgs and the upstream repo.

The upstream maintains it's own separate nix files which can fall out of sync with our repo.

I would like to discuss how we can unify or at least mitigate some of these syncronisation issues with the upstream and our repo.

I personally run the flake directly from upstream and maintain that along with the package in this repo.

This allows me to run the latest commits from upstream so when I need to update nixpkgs it is very simple and smooth for me.

What if we could just pull the upstream flake or other nix files and just use nixpkgs to wrap them? This way we can simply update upstream and this repo will be stripped down a bit to be just a wrapper to call upstream?

I'm open to other suggestions but as it currently stands there is often breaking changes that have to not only be fixed twice, but often not caught until it's merged and causing issues.

examples of this:
https://github.com/ggml-org/llama.cpp/pull/22869
https://github.com/NixOS/nixpkgs/pull/515820

@booxter
@dit7ya
@philiptaron
@xddxdd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518404
