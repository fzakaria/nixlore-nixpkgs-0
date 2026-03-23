From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_1.1.4_=E2=86=92_1.1.5;_multi-output_d?= =?utf-8?q?erivation?=
Date: Mon, 23 Mar 2026 10:27:07 +0000
Message-ID: <501660.c4109556775@nixpkgs.nixlore.dev>
In-Reply-To: <501660@nixpkgs.nixlore.dev>
References: <501660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501660#issuecomment-4109556775
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there are way too many outputs here. It makes sense to have the man page together with the binary program. Who will benefit from the fact that the binary can be installed without the man pages? Who will suffer from the fact that the man-pages must be installed separately? If the second set is larger than the first one (for an appropriate metric), then you might want to reconsider your change.
