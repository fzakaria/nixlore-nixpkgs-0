From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pysptk: migrate to pyproject, enable __structuredAttrs, use finalAttrs, enable tests
Date: Sat, 22 Aug 2026 21:07:56 +0000
Message-ID: <532986.rc3837017571@nixpkgs.nixlore.dev>
In-Reply-To: <532986.patch.aae4bb317db0@nixpkgs.nixlore.dev>
References: <532986@nixpkgs.nixlore.dev> <532986.patch.aae4bb317db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532986#discussion_r3837017571
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysptk/default.nix b/pkgs/development/python-modules/pysptk/default.nix

`setuptools_80` should not be used in dependencies. try with `standard-pkg-resources`
