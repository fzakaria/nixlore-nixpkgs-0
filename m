From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] forgejo-runner: 12.10.2 -> 12.11.1
Date: Sun, 14 Jun 2026 18:11:46 +0000
Message-ID: <531442.r4493352544@nixpkgs.nixlore.dev>
In-Reply-To: <531442@nixpkgs.nixlore.dev>
References: <531442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531442#pullrequestreview-4493352544
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ git log --oneline -1
07b1960a5b8e (HEAD) Merge db153f5baf633b749d4f52ce952cc43275c98271 into 4230fd5e37d4b718e3d9e727279a89345e7c1180

$ nix-build -A forgejo-runner.tests --system x86_64-linux
/nix/store/l219kz6xw5bj2074557az39kq5yp59ic-vm-test-run-forgejo-sqlite3
/nix/store/ls1s8l0fyvl413r69nd2qr15zh9vclyg-vm-test-run-forgejo-sqlite3

$ nix-build -A forgejo-runner --system aarch64-darwin
/nix/store/ch8b9m3yk5p8nyw875cbjmj2bfaab7ny-forgejo-runner-12.11.1
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
