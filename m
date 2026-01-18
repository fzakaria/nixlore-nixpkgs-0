From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] forgejo-runner: 12.5.2 -> 12.5.3
Date: Sun, 18 Jan 2026 15:40:10 +0000
Message-ID: <481228.r3675553041@nixpkgs.nixlore.dev>
In-Reply-To: <481228@nixpkgs.nixlore.dev>
References: <481228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481228#pullrequestreview-3675553041
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A forgejo-runner.tests --system x86_64-linux
/nix/store/m03d3vnbzhp139a9dazmz7f6c2p91b28-vm-test-run-forgejo-sqlite3
/nix/store/h1vawp5g32dsy16gxs4ygp1pc640ky6d-vm-test-run-forgejo-sqlite3
~~~

~~~shellSession
$ nix-build -A forgejo-runner.tests --system aarch64-linux
/nix/store/d38f4kf9zikpypzw2k7dm7074r80igwh-vm-test-run-forgejo-sqlite3
/nix/store/yikzy4bpj69anxs84zhw34fy0xlpv6zl-vm-test-run-forgejo-sqlite3
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
