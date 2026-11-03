From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Tue, 03 Nov 2026 04:23:51 +0000
Message-ID: <571722.c6595405429@nixpkgs.nixlore.dev>
In-Reply-To: <571722@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#issuecomment-6595405429
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to upstream main of 1 November:
- 31 test skips are gone, fixed upstream: the bundle discovery tests (Mesh-LLM/mesh-llm#2630, also two on darwin), two timing tests (Mesh-LLM/mesh-llm#2700, Mesh-LLM/mesh-llm#2723) and the darwin `sysctl` test (Mesh-LLM/mesh-llm#2672).
- Upstream's CI controller crates are excluded like `xtask` (Mesh-LLM/mesh-llm#2755).
- One new skip, for a test that needs the network, linked to its fix Mesh-LLM/mesh-llm#2808.
- The two llama.cpp patches now come from `/commit/<sha>.patch?full_index=1`: GitHub shortened the hashes in its `.patch` output, so the old hashes stopped matching.

Built with the package tests on x86_64-linux, aarch64-linux and aarch64-darwin (GitHub runners); `nixosTests.mesh-llm` passes on x86_64-linux and on the Orin.
