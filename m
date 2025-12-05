From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] COSMIC beta 9
Date: Fri, 05 Dec 2025 04:08:09 +0000
Message-ID: <467552.c3615218748@nixpkgs.nixlore.dev>
In-Reply-To: <467552@nixpkgs.nixlore.dev>
References: <467552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467552#issuecomment-3615218748
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on nixos-unstable (https://github.com/NixOS/nixpkgs/commit/418468ac9527e799809c900eda37cbff999199b6)
revert https://github.com/NixOS/nixpkgs/pull/464981
cherry-pick https://github.com/NixOS/nixpkgs/pull/464707
cherry-pick this PR's 25 commits

https://github.com/NixOS/nixpkgs/compare/nixos-unstable...tiiuae:nixpkgs:cosmic-beta9
https://github.com/tiiuae/ghaf/pull/1616 (the jenkins failure,  one device was off-line during the test cycle)

The revert and first cherry-pick are needed for cross-compiled rust settings see https://github.com/NixOS/nixpkgs/issues/465948

The cosmic DE (cosmic beta 9) builds on aarch64 (native), aarch64 (cross), and x86-64. 
Automated smoke tests pass on all x86 platforms.
Manual testing does not show any major regressions, at least for the basic use cases.
