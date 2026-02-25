From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plotly: fix build with pytest 9 and numpy 2.4
Date: Wed, 25 Feb 2026 19:27:37 +0000
Message-ID: <493409.c3961506637@nixpkgs.nixlore.dev>
In-Reply-To: <493409@nixpkgs.nixlore.dev>
References: <493409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493409#issuecomment-3961506637
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks a lot for handling this, and especially for upstreaming the patches. Actually, I would prefer if we would `fetchpatch` them directly, instead of vendoring them.

Sure! The relevant commits haven't been merged upstream yet, though. Shouldn't we vendor in this case? Referring to [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/73d9a1c6ec12965be0fdfae4d160ea6cdb88add9/pkgs/README.md#fetching-patches) here.
