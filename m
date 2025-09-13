From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mariadb-connector-c: fix build against gcc15
Date: Sat, 13 Sep 2025 19:20:00 +0000
Message-ID: <442634.c3288752475@nixpkgs.nixlore.dev>
In-Reply-To: <442634@nixpkgs.nixlore.dev>
References: <442634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442634#issuecomment-3288752475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've built ``nix-build --expr 'with import ./. { }; mariadb-connector-c_3_3.override { stdenv = gcc15Stdenv; }'``, ``nix-build --expr 'with import ./. { }; mariadb-connector-c_3_2.override { stdenv = gcc15Stdenv; }'`` and ``nix-build --expr 'with import ./. { }; mariadb-connector-c_3_1.override { stdenv = gcc15Stdenv; }'``
