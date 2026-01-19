From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.patchutils: fix build
Date: Mon, 19 Jan 2026 23:30:12 +0000
Message-ID: <479064.c3770435362@nixpkgs.nixlore.dev>
In-Reply-To: <479064@nixpkgs.nixlore.dev>
References: <479064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479064#issuecomment-3770435362
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regarding the nixpkgs-review results:
- linuxKernel.packages.linux_6_6.tbs is broken on master
- tests.fetchpatch2.hunks embeds an incorrect hash on master: this patch just invalidates the inputs so as to reveal an existing error in the test
- tests.testers.runCommand.bork built after the 3rd attempt: probably just a flaky test
