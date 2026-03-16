From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[Backport_release-25.11]_miniflux:_2.2.17_?= =?utf-8?q?=E2=86=92_2.2.18?=
Date: Mon, 16 Mar 2026 14:43:02 +0000
Message-ID: <500261.r3954368198@nixpkgs.nixlore.dev>
In-Reply-To: <500261@nixpkgs.nixlore.dev>
References: <500261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500261#pullrequestreview-3954368198
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A miniflux.tests --system x86_64-linux
/nix/store/qb0gzzpna1gc1nqc31646dsiq1cfdv49-vm-test-run-miniflux

$ nix-build -A miniflux.tests --system aarch64-linux
/nix/store/4dphplnh9i46b0brbsgqlkvsypns0y7j-vm-test-run-miniflux
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
