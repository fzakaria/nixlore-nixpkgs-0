From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dedupe-pylbfgs: fix tests
Date: Thu, 14 May 2026 21:46:47 +0000
Message-ID: <519894.r4293611509@nixpkgs.nixlore.dev>
In-Reply-To: <519894@nixpkgs.nixlore.dev>
References: <519894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519894#pullrequestreview-4293611509
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for getting to the bottom of this! Just one nit: I prefer to use `fetchpatch2` instead of vendoring patch files (https://wiki.nixos.org/wiki/Nixpkgs/Patching_Nixpkgs)
