From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: 3.01 -> 3.02
Date: Tue, 30 Jun 2026 20:12:23 +0000
Message-ID: <536818.c4847535448@nixpkgs.nixlore.dev>
In-Reply-To: <536818@nixpkgs.nixlore.dev>
References: <536818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536818#issuecomment-4847535448
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a second thought. @trofi do you think it is worth to apply the patch for [CVE-2026-6067](https://github.com/advisories/GHSA-6h49-94j7-p577) (namely https://github.com/Malaihashim12/nasm/commit/80ce049f35d3b194d5ba62e8e8e417a5211b35cb) with this update as well.

Updating nasm triggers quite some rebuilds and the patch seems trivial.
