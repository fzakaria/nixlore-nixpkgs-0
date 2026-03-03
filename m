From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_[Backport_release-25.11]_transmission=5F4:_4.0.?= =?utf-8?q?6_=E2=86=92_4.1.0?=
Date: Tue, 03 Mar 2026 07:04:40 +0000
Message-ID: <490130.c3989115585@nixpkgs.nixlore.dev>
In-Reply-To: <490130@nixpkgs.nixlore.dev>
References: <490130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490130#issuecomment-3989115585
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `(cmakeBool "RUN_CLANG_TIDY" false)` gets it to build on `aarch64-darwin`.
