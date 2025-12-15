From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: fix wrapper script variable expansion, and refactor
Date: Mon, 15 Dec 2025 15:51:00 +0000
Message-ID: <470374.c3656367213@nixpkgs.nixlore.dev>
In-Reply-To: <470374@nixpkgs.nixlore.dev>
References: <470374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470374#issuecomment-3656367213
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg test slurm

This test should hang on current nixos-25.11, with or without this pr merged.

I remember slurm worked fine about 1 or 2 months ago in nixos-unstable. Today I found slurm no longer working on my computer and the test hangs forever.

Slurm version update was also blocked by the same issue (https://github.com/NixOS/nixpkgs/pull/452263#pullrequestreview-3340701591).
