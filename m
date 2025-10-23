From: "imatpot" <imatpot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperglot: init at 0.7.3
Date: Thu, 23 Oct 2025 15:07:06 +0000
Message-ID: <444808.c3437528657@nixpkgs.nixlore.dev>
In-Reply-To: <444808@nixpkgs.nixlore.dev>
References: <444808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444808#issuecomment-3437528657
X-GitHub-Login: imatpot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i moved the package back to the python modules, which *somehow* also fixed the `uharfbuzz` issue. no idea why, but the executables from both `nix build` and `nixpkgs-review` work on both my `x86_64-linux` and `aarch64-darwin` systems :tada:
