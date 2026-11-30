From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sane-backends: fix cross
Date: Mon, 30 Nov 2026 21:55:14 +0000
Message-ID: <595762.c7293090662@nixpkgs.nixlore.dev>
In-Reply-To: <595762@nixpkgs.nixlore.dev>
References: <595762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595762#issuecomment-7293090662
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. `nix-build -A nixosTests.sane -A sane-backends -A pkgsCross.aarch64-multiplatform.sane-backends` succeeds.
