From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Sun, 15 Mar 2026 22:38:57 +0000
Message-ID: <493229.r3950732689@nixpkgs.nixlore.dev>
In-Reply-To: <493229@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#pullrequestreview-3950732689
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Currently this PR takes 2 commits from #389487 that split out the by-attribute from the module build in regards to nixos-install, but doesn't do that for nixos-rebuild-ng, despite #389487 also splits it for nixos-rebuid that this pr supposedly continues work for.
