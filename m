From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: enable treesitter tests
Date: Thu, 16 Apr 2026 20:59:10 +0000
Message-ID: <509368.c4263376001@nixpkgs.nixlore.dev>
In-Reply-To: <509368@nixpkgs.nixlore.dev>
References: <509368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509368#issuecomment-4263376001
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those dependencies get to `buildInputs` instead of `checkInputs` (or similar), so you probably download CMake as well

ah yeah that's a mistake. Should be fine to move those around. PRs welcome. worst case we disable tests again.
