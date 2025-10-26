From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix build
Date: Sun, 26 Oct 2025 07:54:50 +0000
Message-ID: <450865.r3380486236@nixpkgs.nixlore.dev>
In-Reply-To: <450865@nixpkgs.nixlore.dev>
References: <450865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450865#pullrequestreview-3380486236
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with `nix-build -A pkgsStatic.openssh pkgsStatic.opensshTest` both on this branch, and cherry-picking these changes onto staging, which is currently on 10.2p1. Both checks worked just fine.

Reviewed-by: numinit <numinit@users.noreply.github.com>
