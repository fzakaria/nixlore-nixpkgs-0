From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ceph: 20.2.2 -> 20.2.3
Date: Tue, 18 Aug 2026 14:11:59 +0000
Message-ID: <553832.c5329403786@nixpkgs.nixlore.dev>
In-Reply-To: <553832@nixpkgs.nixlore.dev>
References: <553832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553832#issuecomment-5329403786
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side note: if we ever build an update script for the *nixpkgs* bots, *cephadm* uses [the container registry tags](https://github.com/ceph/ceph/blob/ff93b87b850b0ab49a95ba0ce8178b79f56f8189/src/pybind/mgr/cephadm/registry.py#L40) to get the current version, so we could query against that too (since the tags on the *ceph/ceph* repo aren't accurate).
