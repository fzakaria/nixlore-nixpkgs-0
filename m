From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] forgejo-runner: 12.5.3 -> 12.6.0
Date: Fri, 23 Jan 2026 20:07:54 +0000
Message-ID: <483066.r3699396196@nixpkgs.nixlore.dev>
In-Reply-To: <483066@nixpkgs.nixlore.dev>
References: <483066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483066#pullrequestreview-3699396196
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A forgejo-runner.tests --system x86_64-linux
/nix/store/csy6agm8ympqq5hfx2ry8rr99vc0jiim-vm-test-run-forgejo-sqlite3
/nix/store/gk94bwhnb9084bjm6p7jmykal8y4fs08-vm-test-run-forgejo-sqlite3
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
