From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.stdenv: use system from stdenv.{build,host}Platform
Date: Tue, 30 Sep 2025 22:26:14 +0000
Message-ID: <447555.c3353990465@nixpkgs.nixlore.dev>
In-Reply-To: <447555@nixpkgs.nixlore.dev>
References: <447555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447555#issuecomment-3353990465
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point! I updated the PR to make that change -- `builtins.currentSystem` is now replaced with `stdenv.buildPlatform.system` and `stdenv.system` is still replaced with `stdenv.hostPlatform.system`.
