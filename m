From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-conduit: 0.10.7 -> 0.10.8
Date: Sat, 30 Aug 2025 16:34:11 +0000
Message-ID: <433559.c3239389564@nixpkgs.nixlore.dev>
In-Reply-To: <433559@nixpkgs.nixlore.dev>
References: <433559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433559#issuecomment-3239389564
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this change actually backportable? It seems to require rust-rocksdb 0.41, which itself requires RocksDB 10.2.1. But stable is on RocksDB 9.10.0, and the major version bump [contains some breaking changes](https://github.com/facebook/rocksdb/blob/main/HISTORY.md#1000-02212025).
