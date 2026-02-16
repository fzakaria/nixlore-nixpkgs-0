From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixtamal:_1.1.0_=E2=86=92_1.1.1?=
Date: Mon, 16 Feb 2026 13:14:46 +0000
Message-ID: <491000.c3908443426@nixpkgs.nixlore.dev>
In-Reply-To: <491000@nixpkgs.nixlore.dev>
References: <491000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491000#issuecomment-3908443426
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not yet compatible with cmdliner 2, is it?

@vbgl last release should have covered it… I renamed in a `let` block to avoid the shadowing issue.
