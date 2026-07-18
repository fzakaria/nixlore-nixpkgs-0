From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland, egl-wayland2: update to latest upstream commits
Date: Sat, 18 Jul 2026 16:47:50 +0000
Message-ID: <543165.r4728897074@nixpkgs.nixlore.dev>
In-Reply-To: <543165@nixpkgs.nixlore.dev>
References: <543165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543165#pullrequestreview-4728897074
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@Fadouse it definitely might be worthwhile splitting these up just on part of the massive amount of packages that `egl-wayland` may actually affect (I think, at least nixpkgs-review is attempting to build a massive amount of dependencies), also the maintainers are slightly different between the two - I'm only on egl-wayland2.

When you do, please makes sure that you do follow the commit conventions, particularly the subject: `pkg_name: old_version -> new_version` (these details are in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md).

Thanks!
