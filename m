From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plotly: fix build with pytest 9 and numpy 2.4
Date: Wed, 25 Feb 2026 21:14:21 +0000
Message-ID: <493409.c3962122173@nixpkgs.nixlore.dev>
In-Reply-To: <493409@nixpkgs.nixlore.dev>
References: <493409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493409#issuecomment-3962122173
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't we vendor in this case? Referring to [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/73d9a1c6ec12965be0fdfae4d160ea6cdb88add9/pkgs/README.md#fetching-patches) here.

Yea, the way the patches are currently applied is the most correct way to do it given the upstream PRs are not merged.
