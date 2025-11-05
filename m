From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild-ng: also consider `--no-build-output` with flake rebuilds
Date: Wed, 05 Nov 2025 21:12:31 +0000
Message-ID: <458863.c3493484543@nixpkgs.nixlore.dev>
In-Reply-To: <458863@nixpkgs.nixlore.dev>
References: <458863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458863#issuecomment-3493484543
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, everything built except for the `vm-test-run-nixos-rebuild-target-host` test.

One of the first things I want to do after removing the old `nixos-rebuild` code is to start to clean-up those VM tests. There are some things they test that doesn't make sense (for example, things that are better tested as unit tests). And again, they are too slow sometimes to be useful, and very brittle.
