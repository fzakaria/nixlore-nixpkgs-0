From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] toml11: 3.7.1 -> 4.4.0
Date: Mon, 15 Sep 2025 18:45:49 +0000
Message-ID: <442682.c3293476283@nixpkgs.nixlore.dev>
In-Reply-To: <442682@nixpkgs.nixlore.dev>
References: <442682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442682#issuecomment-3293476283
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixVersions.git` would be fixed by a bump, as would `lixPackageSets.git.nix` (see https://github.com/NixOS/nixpkgs/pull/424775). Discussed with @xokdvium and breaking `nixVersions.git` for now seems okay. `nixStatic` failure is pre‐existing. `tests.devShellTools.nixos` looks obviously unrelated.

`foundationdb` and `nanoboyadvance` are real regressions. I will take a brief look at those, but don’t think we need to block long on them.
