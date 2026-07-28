From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Override arrow-cpp 24 -> 23 to fix build
Date: Tue, 28 Jul 2026 17:03:12 +0000
Message-ID: <542348.c5107255581@nixpkgs.nixlore.dev>
In-Reply-To: <542348@nixpkgs.nixlore.dev>
References: <542348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542348#issuecomment-5107255581
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any workaround until this pr is merged?

The issue has had [a quickfix overlay](https://github.com/NixOS/nixpkgs/issues/542206#issuecomment-4981075375) for a while, it should still work as-is.

*Edit*: This of course only applies if you do need Ceph itself (in which case recompiling is sort of hard to avoid). If you don't actually need Ceph, try to cut it out elsewhere (e.g. use *qemu* instead of *qemu-full*).
