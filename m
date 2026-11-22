From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.woob: replace python-jose with pyjwt
Date: Sun, 22 Nov 2026 13:37:33 +0000
Message-ID: <591730.c7079944240@nixpkgs.nixlore.dev>
In-Reply-To: <591730@nixpkgs.nixlore.dev>
References: <591730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591730#issuecomment-7079944240
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

IMO acceptable, because it's a security fix (replacing a known-vulnerable unmaintained dependency with a maintained one).
