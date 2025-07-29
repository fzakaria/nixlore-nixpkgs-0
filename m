From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] miniflux: 2.2.10 -> 2.2.11
Date: Tue, 29 Jul 2025 00:40:28 +0000
Message-ID: <428970.r3064883565@nixpkgs.nixlore.dev>
In-Reply-To: <428970@nixpkgs.nixlore.dev>
References: <428970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428970#pullrequestreview-3064883565
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A miniflux.tests --system x86_64-linux
/nix/store/6dhvk11162b7y2hvhp4lss805mirnzw7-vm-test-run-miniflux

# nix-build -A miniflux.tests --system aarch64-linux
/nix/store/q5l5xv2qfhi77a2hi5f2abg9iipgjs7g-vm-test-run-miniflux
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
