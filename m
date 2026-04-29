From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] forgejo: 15.0.0 -> 15.0.1; forgejo-lts 11.0.12 -> 11.0.13
Date: Wed, 29 Apr 2026 16:49:51 +0000
Message-ID: <514782.r4199008530@nixpkgs.nixlore.dev>
In-Reply-To: <514782@nixpkgs.nixlore.dev>
References: <514782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514782#pullrequestreview-4199008530
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I force-pushed to amend your commit so it says `forgejo-lts: 11.0.12 -> 11.0.13` instead of `forgejo: 11.0.12 -> 11.0.13`.

~~~shellSession
$ nix-build -A forgejo.tests -A forgejo-lts.tests --system x86_64-linux
/nix/store/kgiyk0scn7ps9w12y7khm4kb75xwb3ga-vm-test-run-forgejo-mysql
/nix/store/6m6lq52s10yfhbx6lp8dn10v5l9ic7wm-vm-test-run-forgejo-postgres
/nix/store/g4kpc5pf22my2m7whanf8b1ajq3b5wy7-vm-test-run-forgejo-sqlite3
/nix/store/50dlcwai0zjxl2kcykgppyjmacrlk4hw-vm-test-run-forgejo-mysql
/nix/store/6k24bfij1f1pjx9112b95l0r87gl1zcq-vm-test-run-forgejo-postgres
/nix/store/ls99bb1rac0q2i33czlrlaa8bhcy7a4m-vm-test-run-forgejo-sqlite3
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
