From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tamarin-prover:_1.10.0_=E2=86=92_1.12.0?=
Date: Mon, 09 Mar 2026 16:09:10 +0000
Message-ID: <498137.c4024906724@nixpkgs.nixlore.dev>
In-Reply-To: <498137@nixpkgs.nixlore.dev>
References: <498137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498137#issuecomment-4024906724
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl, @thoughtpolice: This proposed update will break tamarin-prover, as graphs won't be shown anymore in the GUI. Note that the build has changed since 1.12.0: the Makefile now uses npm to build the frontend.
