From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 20.2.2 -> 20.2.3
Date: Sun, 16 Aug 2026 13:45:31 +0000
Message-ID: <553324.c5307740258@nixpkgs.nixlore.dev>
In-Reply-To: <553324@nixpkgs.nixlore.dev>
References: <553324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553324#issuecomment-5307740258
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changelog looks good.

Our VM tests (`NIX_PATH=nixpkgs=. nix-build --no-out-link '<nixpkgs>' -A ceph.tests`) all pass on this.
