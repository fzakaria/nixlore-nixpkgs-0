From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_w3m:_0.5.3+git20230121_=E2=86=92_0.5.4;_add_toa?= =?utf-8?q?stal_to_maintainers?=
Date: Fri, 15 Aug 2025 03:29:01 +0000
Message-ID: <430585.c3190504293@nixpkgs.nixlore.dev>
In-Reply-To: <430585@nixpkgs.nixlore.dev>
References: <430585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430585#issuecomment-3190504293
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 430585 -p w3m --no-shell` is building _a lot_ of packages (as pointed out). GNU coreutils 9.7 had a failure after an hour of compiling the universe across 2 machines. Rebasing, as maybe that is fixed.
