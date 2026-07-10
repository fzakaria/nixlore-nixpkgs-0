From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] forgejo-runner: 12.12.0 -> 12.13.0
Date: Fri, 10 Jul 2026 18:01:50 +0000
Message-ID: <540417.r4673871414@nixpkgs.nixlore.dev>
In-Reply-To: <540417@nixpkgs.nixlore.dev>
References: <540417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540417#pullrequestreview-4673871414
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A forgejo-runner.tests --system x86_64-linux
/nix/store/c3bqdbmimghd244l9xrf8ckm22if98gi-vm-test-run-forgejo-sqlite3
/nix/store/c3bqdbmimghd244l9xrf8ckm22if98gi-vm-test-run-forgejo-sqlite3

$ nix-build -A forgejo-runner.tests --system aarch64-linux
/nix/store/b4w43rif088rfbmyfyxpgzca7q600vmg-vm-test-run-forgejo-sqlite3
/nix/store/b4w43rif088rfbmyfyxpgzca7q600vmg-vm-test-run-forgejo-sqlite3

$ nix-build -A forgejo-runner --system aarch64-darwin
/nix/store/rsaqxnb7z2fi7879dipvsdg1i7kl54mw-forgejo-runner-12.13.0
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
