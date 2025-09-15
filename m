From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.firedrake-fiat: 2025.4.1 -> 2025.4.2
Date: Mon, 15 Sep 2025 00:11:58 +0000
Message-ID: <442837.r3222597120@nixpkgs.nixlore.dev>
In-Reply-To: <442837@nixpkgs.nixlore.dev>
References: <442837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442837#pullrequestreview-3222597120
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

python3Packages.firedrake broken due to upstream python3Packages.islpy broken (will be fixed when switching to isl_0_27).
This upgrade should be compatible with python3Packages.firedrake.

Reviewed-by: qbisi <qbisi@users.noreply.github.com>
