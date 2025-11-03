From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boolector: 3.2.3 -> 3.2.4
Date: Mon, 03 Nov 2025 03:07:29 +0000
Message-ID: <457033.r3409269073@nixpkgs.nixlore.dev>
In-Reply-To: <457033@nixpkgs.nixlore.dev>
References: <457033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457033#pullrequestreview-3409269073
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Using
```nix
postPatch = ''
  substituteInPlace CMakeLists.txt \
    --replace-fail "cmake_minimum_required(VERSION 3.3)" "cmake_minimum_required(VERSION 3.10)"
'';
```
is preferred according to https://github.com/NixOS/nixpkgs/issues/445447.
