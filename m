From: "vytas7" <vytas7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.falcon: refactor
Date: Sun, 19 Jul 2026 20:30:10 +0000
Message-ID: <543185.rc3611303134@nixpkgs.nixlore.dev>
In-Reply-To: <543185.rc3611271041@nixpkgs.nixlore.dev>
References: <543185@nixpkgs.nixlore.dev> <543185.rc3611271041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543185#discussion_r3611303134
X-GitHub-Login: vytas7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix

[`orjson 3.11.9`](https://pypi.org/project/orjson/3.11.9/) seems to actually already support 3.15, but the precompiled wheel is obviously unavailable until 3.15 reaches rc1.

In the upstream CI, we want to avoid potentially lengthy Rust compilation, so that is not officially tested. But if you already have means to compile it in the Nix package tree, the tests _should_ pass. So your call.
