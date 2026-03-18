From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.23.0 -> 1.24.1
Date: Wed, 18 Mar 2026 07:34:09 +0000
Message-ID: <481765.c4080336049@nixpkgs.nixlore.dev>
In-Reply-To: <481765@nixpkgs.nixlore.dev>
References: <481765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481765#issuecomment-4080336049
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To anyone following along:
1. Updating gnulib creates too many issues with other packages, as software in nixpgs using gnulib (e.g. man-db, idutils, etc.) seems to move slower than groff in regards to following changes in gnulib.
2. While building groff from the source tree requires (an updated) gnulib, it seems that building groff from a distribution archive works just fine.
