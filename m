From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_cosh:_0.4.0_=E2=86=92_0.4.1;_vimPlugins.cosh:_i?= =?utf-8?q?nit_at_0.4.1?=
Date: Fri, 16 Oct 2026 03:25:55 +0000
Message-ID: <574272.c6207388584@nixpkgs.nixlore.dev>
In-Reply-To: <574272@nixpkgs.nixlore.dev>
References: <574272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574272#issuecomment-6207388584
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…Now as for Darwin, I know nothing & would prefer to to know much about the platform. Clearly it built on Darwin, but now with the tests on, we can see the epoll issues. We could just set the platform … or YOLO disable the checks on Darwin (or maybe it’s okay to skip just the epoll branches). I will look at it.
