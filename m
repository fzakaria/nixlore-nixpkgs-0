From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Sun, 08 Nov 2026 09:54:21 +0000
Message-ID: <571722.c6720051348@nixpkgs.nixlore.dev>
In-Reply-To: <571722@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#issuecomment-6720051348
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to Mesh-LLM main of 2026-11-08, with capsules 0.1.16 in #583565. Two workarounds are gone now that Mesh-LLM/mesh-llm#2885 and #2883 are merged: skippy-tools' ggml link edit and the skip of the ACL tests, which now run in the sandbox. Everything builds and its tests pass on x86_64-linux, aarch64-linux and aarch64-darwin, and a Jetson Orin Nano (CUDA 12.6) serves models with this head.

*Prepared with Claude Code (claude-opus-5-5).*
