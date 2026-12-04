From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn-frontend: 1.33.0 -> 1.34.0
Date: Fri, 04 Dec 2026 20:26:25 +0000
Message-ID: <597368.r6196274655@nixpkgs.nixlore.dev>
In-Reply-To: <597368@nixpkgs.nixlore.dev>
References: <597368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597368#pullrequestreview-6196274655
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The BF16 and quantized kernels in `python/cudnn/gemm/batch_invariant/` adapt
FlashInfer's batch-invariant GEMMs. The kernels and the adapted BF16 input
generator in `test/python/gemm/batch_invariant/test_flashinfer_integration.py`
retain the upstream Apache-2.0 license and attribution.

Some parts are Apache 2?
