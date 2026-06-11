From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] python3Packages.pygobject3: 3.56.2 -> 3.56.3
Date: Thu, 11 Jun 2026 07:32:58 +0000
Message-ID: <530596.r4474645681@nixpkgs.nixlore.dev>
In-Reply-To: <530596@nixpkgs.nixlore.dev>
References: <530596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530596#pullrequestreview-4474645681
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Change should be acceptable for the release
- Verified that all of `python3{13,14}Packages.pygobject3` and `gnome-music` build (and `gnome-music` runs) on `x86_64-linux` after rebasing on the merge base between `release-26.05` and `staging-26.05` (63edff594fba64e735ce974f8da64b3582013b63 at the time of writing)

Reviewed-by: thunze <thunze@users.noreply.github.com>
