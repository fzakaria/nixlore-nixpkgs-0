From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[Backport_release-25.05]_prometheus:_3.4.2_?= =?utf-8?q?=E2=86=92_3.5.0?=
Date: Fri, 18 Jul 2025 19:41:27 +0000
Message-ID: <425563.c3090536385@nixpkgs.nixlore.dev>
In-Reply-To: <425563@nixpkgs.nixlore.dev>
References: <425563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425563#issuecomment-3090536385
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported upstream: https://github.com/prometheus/prometheus/issues/16714#issuecomment-3090528197

Will either revert or disable the test asap. The failing test is apparently not that important and can be skipped according to the discussion on the issue.
