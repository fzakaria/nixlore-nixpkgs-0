From: "bugarela" <bugarela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quint: 0.32.0 -> 0.33.0
Date: Fri, 09 Oct 2026 17:37:02 +0000
Message-ID: <571312.r5473381234@nixpkgs.nixlore.dev>
In-Reply-To: <571312@nixpkgs.nixlore.dev>
References: <571312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571312#pullrequestreview-5473381234
X-GitHub-Login: bugarela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested the new stuff, all good:
```
nix run github:NixOS/nixpkgs/pull/571312/head#quint verify ~/quint-oss/quint/testFixture/apalache/actionProperties.qnt -- --main intro --temporal jumpsViolated --backend tlc

nix run github:NixOS/nixpkgs/pull/571312/head#quint verify ~/quint-oss/quint/testFixture/apalache/actionProperties.qnt -- --main intro --temporal nextHolds --backend tlc
```

Reviewed-by: bugarela <bugarela@users.noreply.github.com>
