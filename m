From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[Backport_release-25.11]_ocamlPackages.graphics?= =?utf-8?q?:_5.1.2_=E2=86=92_5.2.0?=
Date: Tue, 25 Nov 2025 15:46:32 +0000
Message-ID: <464954.c3576320887@nixpkgs.nixlore.dev>
In-Reply-To: <464954@nixpkgs.nixlore.dev>
References: <464954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464954#issuecomment-3576320887
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure itself is indeed just noise, it would go away on a re-run... but the fact that the commit was still merged, shows there is a problem: We didn't make all of the merge queue jobs actually *required*. Will fix, thanks for the report.
