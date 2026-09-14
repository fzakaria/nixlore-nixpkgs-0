From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-* fix build errors
Date: Mon, 14 Sep 2026 15:16:39 +0000
Message-ID: <563117.c5666255818@nixpkgs.nixlore.dev>
In-Reply-To: <563117@nixpkgs.nixlore.dev>
References: <563117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563117#issuecomment-5666255818
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built on aarch64-linux on the second attempt.  Flakiness:
```
FAILED test_devpi_server/test_mirror.py::TestMirrorStageprojects::test_simplelinks_timeout - AssertionError: assert not True
==== 1 failed, 1136 passed, 1 deselected, 30 warnings in 428.65s (0:07:08) =====
```
