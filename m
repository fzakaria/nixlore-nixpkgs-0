From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fully vendored rocksdb
Date: Wed, 15 Apr 2026 11:49:14 +0000
Message-ID: <509666.c4251722603@nixpkgs.nixlore.dev>
In-Reply-To: <509666@nixpkgs.nixlore.dev>
References: <509666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509666#issuecomment-4251722603
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not in `pkgs/by-name`? Maybe someone else needs this specific version at some point.

Your request to not use *overrideAttrs* for vendoring this package would conflict with a potential request to [package this like the rest of the *rocksdb* packages](https://github.com/NixOS/nixpkgs/blob/4c1018dae018162ec878d42fec712642d214fdfa/pkgs/top-level/all-packages.nix#L7381-L7434).
If you would like to see this version of RocksDB packaged for the rest of the tree without *overrideAttrs* then I would like to ask you to talk to the respective maintainers of those packages first.
