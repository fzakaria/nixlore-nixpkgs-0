From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Sun, 02 Nov 2025 10:04:29 +0000
Message-ID: <457424.c3477820902@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3477820902
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected the presence of `cuda_nvcc` in `nccl`'s runtime dependencies.
It happened in https://github.com/NixOS/nixpkgs/commit/e4a66e95b2ce8dc8fcc45b4406148d5a6dbc1b60 (between `24.11` and `25.05`).
