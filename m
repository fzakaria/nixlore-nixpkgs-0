From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.duckdb: fix build
Date: Thu, 20 Nov 2025 01:17:01 +0000
Message-ID: <462370.r3485291716@nixpkgs.nixlore.dev>
In-Reply-To: <462370@nixpkgs.nixlore.dev>
References: <462370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462370#pullrequestreview-3485291716
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment above `all =` should be removed and instead a line like
```nix
# FIXME package adbc-driver-manager
```
added inside the list.
