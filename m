From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kurbopy: 0.11.1 -> 0.13.1
Date: Sun, 08 Mar 2026 00:22:08 +0000
Message-ID: <497695.r3910224116@nixpkgs.nixlore.dev>
In-Reply-To: <497695@nixpkgs.nixlore.dev>
References: <497695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497695#pullrequestreview-3910224116
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No release notes for kurbopy itself... I reviewed the commit log and cannot see much significant, this is basically just following the kurbo library from 0.11.1 to 0.13.0.

According to https://github.com/linebender/kurbo/blob/main/CHANGELOG.md#0120-2025-09-04 kurbo had a few API incompatible changes in 0.12.0 but I assume fontbakery is the only real consumer of this and is presumably not impacted by the API changes since it still passed its tests.

Reviewed-by: danc86 <danc86@users.noreply.github.com>
