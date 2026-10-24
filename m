From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rPackages: update CRAN and BioC, add license metadata
Date: Sat, 24 Oct 2026 20:49:21 +0000
Message-ID: <576371.r5639953232@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371#pullrequestreview-5639953232
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

BioC status
- SingleR will be fixed in the next release (bioc 3.24), so no need to do a temporary one
- CNAnorm fails because of newer fortran, but  I couldn't find a way to relax the stricter checks
- Some long standing  issues
- Many fail on Bioc builders too

All in all it looks good. I can try to fix a few more CRAN packages, but nothing that would prevent a merge to master

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
