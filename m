From: "fstracke" <fstracke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hamlib: rigctld `send_raw` Stack Out-of-Bounds Write and Uninitialized Memory Disclosure
Date: Fri, 18 Sep 2026 17:01:04 +0000
Message-ID: <564516.c5733365249@nixpkgs.nixlore.dev>
In-Reply-To: <564516@nixpkgs.nixlore.dev>
References: <564516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564516#issuecomment-5733365249
X-GitHub-Login: fstracke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for hamlib_4 in https://github.com/NixOS/nixpkgs/pull/564641. hamlib_3 should be unaffected by the CVE. The bug was introduced after the last v3 release.
