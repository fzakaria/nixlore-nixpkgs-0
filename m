From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] matrix-tuwunel: 1.9.0 -> 1.9.1
Date: Fri, 18 Sep 2026 13:12:01 +0000
Message-ID: <564562.c5730484493@nixpkgs.nixlore.dev>
In-Reply-To: <564562@nixpkgs.nixlore.dev>
References: <564562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564562#issuecomment-5730484493
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already backported manually and deployed to my server.  Everything's been running fine for the last week.

The changes to the derivation are a bit longer than usual, but we're just mirroring what upstream did in this patch-level version bump.  The worst case is that these changes have some impact on performance, although upstream claim that shouldn't be the case.  So, this is still fine to backport.
