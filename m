From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_wails_2.17.0_=E2=86=92_3.1.0?=
Date: Wed, 04 Nov 2026 11:09:58 +0000
Message-ID: <583130.c6629120315@nixpkgs.nixlore.dev>
In-Reply-To: <583130@nixpkgs.nixlore.dev>
References: <583130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583130#issuecomment-6629120315
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the context! I'm already working on updating wails3 to 3.1.0 - a PR is coming soon.

About naming: in nixpkgs, an unnumbered attribute isn't necessarily the "latest stable". It's just the default package for that name. A numbered one like `wails3` is used when a major version is kept as a separate package, usually because major versions differ a lot. So `wails` = 2.x and `wails3` = 3.x is a normal setup, and the 3.1.0 bump belongs in `wails3`.
