From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] miniflux: 2.2.16 -> 2.2.17, remove apparmor from tests
Date: Sat, 14 Feb 2026 17:37:07 +0000
Message-ID: <490451.r3802213867@nixpkgs.nixlore.dev>
In-Reply-To: <490451@nixpkgs.nixlore.dev>
References: <490451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490451#pullrequestreview-3802213867
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ git describe 
25.11-5335-gc73bcf403ede

$ nix-build -A nixosTests.miniflux --system aarch64-linux
/nix/store/a9hrfavgy0s536pl8sa5baqgc7grm4z2-vm-test-run-miniflux

$ nix-build -A nixosTests.miniflux --system x86_64-linux
/nix/store/qc74sk4dihmjqhd27kyjh8502v15z8m5-vm-test-run-miniflux
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
