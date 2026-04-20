From: "macalinao" <macalinao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-buffa-packaging: init at 0.9.2
Date: Mon, 20 Apr 2026 00:03:13 +0000
Message-ID: <511580.c4277124957@nixpkgs.nixlore.dev>
In-Reply-To: <511580@nixpkgs.nixlore.dev>
References: <511580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511580#issuecomment-4277124957
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified cross-platform builds via CI in my downstream overlay [macalinao/additional-nix-packages](https://github.com/macalinao/additional-nix-packages), where `nix flake check` builds `protoc-gen-buffa-packaging` on the full matrix.

Latest successful run: https://github.com/macalinao/additional-nix-packages/actions/runs/24640354478

Per-architecture jobs:
- x86_64-linux (ubuntu-latest): https://github.com/macalinao/additional-nix-packages/actions/runs/24640354478/job/72043104540
- aarch64-linux (ubuntu-24.04-arm): https://github.com/macalinao/additional-nix-packages/actions/runs/24640354478/job/72043104529
- x86_64-darwin (macos-15-intel): https://github.com/macalinao/additional-nix-packages/actions/runs/24640354478/job/72043104528
- aarch64-darwin (macos-latest): https://github.com/macalinao/additional-nix-packages/actions/runs/24640354478/job/72043104535
