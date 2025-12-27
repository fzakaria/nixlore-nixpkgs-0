From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] forgejo-runner: 12.2.0 -> 12.3.1
Date: Sat, 27 Dec 2025 14:48:52 +0000
Message-ID: <474427.r3614342048@nixpkgs.nixlore.dev>
In-Reply-To: <474427@nixpkgs.nixlore.dev>
References: <474427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474427#pullrequestreview-3614342048
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A forgejo-runner.tests --system aarch64-linux
/nix/store/cifmgspq4njh416mqq4gxdz5gzs79sd7-vm-test-run-forgejo-sqlite3

$ nix-build -A forgejo-runner.tests --system x86_64-linux
/nix/store/aa18f6r6swfk086bwzlxq0hq90d6y4c2-vm-test-run-forgejo-sqlite3
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
