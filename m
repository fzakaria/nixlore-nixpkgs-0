From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] forgejo: 16.0.0 -> 16.0.1
Date: Tue, 21 Jul 2026 13:45:02 +0000
Message-ID: <544216.r4745261102@nixpkgs.nixlore.dev>
In-Reply-To: <544216@nixpkgs.nixlore.dev>
References: <544216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544216#pullrequestreview-4745261102
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A forgejo.tests --system x86_64-linux
/nix/store/q3l8ykbrjznf68fkz7ipwv3dzn69f09p-vm-test-run-forgejo-mysql
/nix/store/lz7l918s0c2djc7dasxb62s8nx9nndzj-vm-test-run-forgejo-postgres
/nix/store/b8jng05djv5yd3k8djcqd3jpznz16hji-vm-test-run-forgejo-sqlite3

$ nix-build -A forgejo.tests --system aarch64-linux
/nix/store/kfbqffb4vnbi7h8pawm9zs5yzflkkw5y-vm-test-run-forgejo-mysql
/nix/store/mfi515igchb078zkram71i3nzdn2pszv-vm-test-run-forgejo-postgres
/nix/store/7xdvmfhmg366hy39gxmcq2yr0pm913wm-vm-test-run-forgejo-sqlite3
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
