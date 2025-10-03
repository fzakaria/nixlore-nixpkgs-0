From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epkowa: modernize plugin definition
Date: Fri, 03 Oct 2025 21:40:44 +0000
Message-ID: <448329.c3367288070@nixpkgs.nixlore.dev>
In-Reply-To: <448329@nixpkgs.nixlore.dev>
References: <448329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448329#issuecomment-3367288070
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi

Proprietary scanner drivers are near impossible to test for me as a maintainer as I obviously don't have access to all of these models of scanners. Additionally I have already experienced subtle regressions in the SANE ecosystem that took months to fix because it took time for the right combination of hardware to reveal the bug and for the affected people to report it. As a result, **I am opposed to 100% stylistic changes that still bear the risk of regressions** for epkowa.

If you could make your change without changing hash, then there would be no risk of regression.
