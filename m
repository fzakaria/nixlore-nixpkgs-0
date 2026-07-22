From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarocks-packages.csv: fix unsupported comment + bumped luarocks-nix
Date: Wed, 22 Jul 2026 11:14:52 +0000
Message-ID: <505122.c5045119196@nixpkgs.nixlore.dev>
In-Reply-To: <505122@nixpkgs.nixlore.dev>
References: <505122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505122#issuecomment-5045119196
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to treefmt's inability to check only the diff, the trailing white spaces from this PR is causing CI checks of other PRs to fail, including
- PR #544225
- PR #544370
