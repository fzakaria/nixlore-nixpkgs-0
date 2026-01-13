From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] forgejo-runner: 12.5.0 -> 12.5.2
Date: Tue, 13 Jan 2026 21:23:17 +0000
Message-ID: <479814.r3657995845@nixpkgs.nixlore.dev>
In-Reply-To: <479814@nixpkgs.nixlore.dev>
References: <479814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479814#pullrequestreview-3657995845
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A forgejo-runner.tests --system x86_64-linux
/nix/store/px3nysmssqkckvh5k4gxrjdrsgd2s67h-vm-test-run-forgejo-sqlite3
/nix/store/anxs29jn9s826q4grd96s8cyqxji1k8p-vm-test-run-forgejo-sqlite3
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
