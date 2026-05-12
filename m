From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhd2vl: 0-unstable-2022-12-26 -> 0-unstable-2026-02-16
Date: Tue, 12 May 2026 05:44:24 +0000
Message-ID: <519221.r4269453514@nixpkgs.nixlore.dev>
In-Reply-To: <519221@nixpkgs.nixlore.dev>
References: <519221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519221#pullrequestreview-4269453514
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Builds and works without problems.
However, the upstream `Makefile` has properly separated the test target out of the build target. The checks which caused the compilation failure previously is simply skipped now.
Better to add `doCheck = true` and fix/skip the individual failure instead of skipping the testing entirely.
