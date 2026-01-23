From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: fix build failure with -D_FORTIFY_SOURCE
Date: Fri, 23 Jan 2026 10:39:09 +0000
Message-ID: <483019.c3789601620@nixpkgs.nixlore.dev>
In-Reply-To: <483019@nixpkgs.nixlore.dev>
References: <483019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483019#issuecomment-3789601620
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about using `fetchpatch` from upstream instead of `substituteInPlace` ?

Link to the patch: https://patch-diff.githubusercontent.com/raw/RTimothyEdwards/magic/pull/485.patch
