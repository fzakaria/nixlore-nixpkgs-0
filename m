From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] forgejo-runner: 12.13.0 -> 12.13.1
Date: Sun, 19 Jul 2026 18:34:10 +0000
Message-ID: <543551.r4731267734@nixpkgs.nixlore.dev>
In-Reply-To: <543551@nixpkgs.nixlore.dev>
References: <543551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543551#pullrequestreview-4731267734
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A forgejo-runner.tests --system x86_64-linux
/nix/store/3krk7g1lqlxi0cxickpd287xn71v9n84-vm-test-run-forgejo-sqlite3
/nix/store/mq0f3c9xqrcp3yrganqmv0nir4xdhmrk-vm-test-run-forgejo-sqlite3

$ nix-build -A forgejo-runner.tests --system aarch64-linux
/nix/store/w6phl0xaqv1c90sn348068hix44nwdbc-vm-test-run-forgejo-sqlite3
/nix/store/1q41z0fs4cqvqnm5k0cp663bsfnmwv7r-vm-test-run-forgejo-sqlite3

$ nix-build -A forgejo-runner --system aarch64-darwin
/nix/store/44zz6lksinkmj5vl7l34d63xyk1syama-forgejo-runner-12.13.1
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
