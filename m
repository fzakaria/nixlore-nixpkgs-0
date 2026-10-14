From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Wed, 14 Oct 2026 14:27:51 +0000
Message-ID: <571722.c6170704325@nixpkgs.nixlore.dev>
In-Reply-To: <571722@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#issuecomment-6170704325
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a short status, where I am: 
- Merged upstream: Mesh-LLM/mesh-llm#2303 and #2392. With the next MeshLLM release, the three --replace-fails and NVCC_APPEND_FLAGS go away.
- Open upstream: Mesh-LLM/mesh-llm#2438 (glibc check), which would drop MESH_LLM_GLIBC_VERSION.
- In progress: build tests for ROCm and NCCL, mesh-llm-cuda/mesh-llm-rocm variants, a slimmer module.
- Ready for review once the next MeshLLM release is in
