From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Mon, 05 Oct 2026 21:19:56 +0000
Message-ID: <570621.c6003144764@nixpkgs.nixlore.dev>
In-Reply-To: <570621@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#issuecomment-6003144764
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluated locally on x86_64-linux -- No rebuilds, no changed package.

Evaluation report benchmarking comparison with Claude Code:

## Per-commit eval cost (deterministic metrics, % change)

metric | commit1 prioritise | commit2 convert→unsupportedPython | commit3 throw overridePyAttrs | cumulative
-- | -- | -- | -- | --
nrFunctionCalls | −0.00% | +0.41% | 0 (unchanged) | +0.41%
values.number | −0.00% | +0.19% | −0.02% | +0.16%
nrThunks | −0.00% | +0.24% | −0.04% | +0.20%
envs.number | −0.00% | +0.35% | −0.05% | +0.30%
nrLookups | +0.00% | +0.17% | −0.00% | +0.17%
gc.totalBytes | +0.00% | +0.18% (+4.6 MB) | −0.00% | +0.18% (+4.5 MB)
