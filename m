From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_clickhouse:_25.8.2.29-lts_=E2=86=92_25.9.2.1-st?= =?utf-8?q?able,_clickhouse-lts:_25.8.2.29-lts_=E2=86=92_25.8.7.3-lts?=
Date: Mon, 29 Sep 2025 08:32:20 +0000
Message-ID: <446089.c3345675111@nixpkgs.nixlore.dev>
In-Reply-To: <446089@nixpkgs.nixlore.dev>
References: <446089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446089#issuecomment-3345675111
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there's little point in building the same code for two packages when there's a new release in a few weeks time.

This is fixable. Drop the `-lts` string from `pname` and then there will be no rebuild if the source is the same:
https://github.com/NixOS/nixpkgs/blob/011d73182c5dca2e3c9b34b10972484a49a3e350/pkgs/by-name/cl/clickhouse/generic.nix#L35
