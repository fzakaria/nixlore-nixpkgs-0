From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Sat, 07 Nov 2026 10:27:53 +0000
Message-ID: <571722.c6705619813@nixpkgs.nixlore.dev>
In-Reply-To: <571722@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#issuecomment-6705619813
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction to my comment above: the llama.cpp patches are still needed. JetPack 6 (Jetson Orin) uses `cudaPackages_12_6`, whose host compiler GCC 13.5 rejects the `+sme` variants, and the CUDA build fails there; I had only tested CUDA 12.8 and 13. They're back, with a comment naming that case.

*Prepared with Claude Code (claude-opus-5-5).*
