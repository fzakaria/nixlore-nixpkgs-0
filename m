From: "vinylen" <vinylen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rook-ceph: 0.9.6 -> 0.10.0
Date: Wed, 18 Nov 2026 10:14:49 +0000
Message-ID: <589250.r5954589592@nixpkgs.nixlore.dev>
In-Reply-To: <589250@nixpkgs.nixlore.dev>
References: <589250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589250#pullrequestreview-5954589592
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built the exact PR commit, cc04eaa3550d, in a Nix sandbox on x86_64-linux. The build and Go unit tests passed without the tag. Both the upstream source and vendored dependency hashes matched the PR. The upstream Makefile sets ceph_preview for go-ceph, but the package’s vendor tree contains neither go-ceph nor any Go files that use the tag.

Reviewed-by: vinylen <vinylen@users.noreply.github.com>
