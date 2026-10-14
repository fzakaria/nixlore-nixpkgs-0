From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Wed, 14 Oct 2026 20:07:09 +0000
Message-ID: <571722.c6177294373@nixpkgs.nixlore.dev>
In-Reply-To: <571722@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#issuecomment-6177294373
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: 
the in-progress items are done and tested on the current head:
- `mesh-llm-cuda`/`mesh-llm-rocm` variants and a slimmer module.
- ROCm and CUDA+NCCL build-tested (the ROCm test found and fixed a packaging bug); CUDA checked on a Jetson Orin Nano.
- A nightly build against MeshLLM `main` now runs in kleinbem/nix-packages.

.. waiting for the next MeshLLM release :-)
