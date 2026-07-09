From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Vulnerability_in_the_OpenSSH_GSSAPI_delta_included_in_vario?= =?utf-8?q?us_Linux_=E2=80=A6?=
Date: Thu, 09 Jul 2026 22:15:15 +0000
Message-ID: <499626.c4930035300@nixpkgs.nixlore.dev>
In-Reply-To: <499626@nixpkgs.nixlore.dev>
References: <499626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499626#issuecomment-4930035300
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is resolved, and can be closed.

The fix is in:

 - https://salsa.debian.org/ssh-team/openssh/-/commit/cd1feaf51f74c576d8dc4cbfe679467f8a0566dc

Found (non-exhaustively) in the tags:

 - `debian/1%10.2p1-6`
 - `debian/1%10.3p1-1`

The patch [was updated to `debian/1%10.2p1-6`](https://github.com/NixOS/nixpkgs/commit/aa13fbfb81d1819c2665f7c20bd0574c5f2795a1) in #507169.
