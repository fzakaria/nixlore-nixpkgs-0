From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: 15 -> 16
Date: Sat, 08 Aug 2026 19:48:30 +0000
Message-ID: <537781.c5227817926@nixpkgs.nixlore.dev>
In-Reply-To: <537781@nixpkgs.nixlore.dev>
References: <537781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537781#issuecomment-5227817926
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's mostly orthogonal, but 16.2 [should happen soon](https://gcc.gnu.org/pipermail/gcc/2026-July/248463.html):
> 
> > there will be a release candidate on Friday Jul 31st with the release following on Aug 7th if no issues occur.

(just referencing) we now have this, things seem fine from my basic testing. it's actually fixing some issues we had, e.g. the array-bounds false positive in binaryen.
