From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Tue, 12 Aug 2025 19:00:16 +0000
Message-ID: <427944.c3180609121@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3180609121
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a short term workaround try building for local targets [ "gfx9-generic" "gfx90a" ]

Attempting this, I am seeing the following:
```
composable_kernel-gfx9-generic-gfx90a-gemm_multiply_multiply> make: *** No rule to make target 'device_gemm_multiply_multiply_instance'.  Stop.
error: builder for '/nix/store/a5anj6v1ji04vmcpf0y9f7ymmg9b4ch5-composable_kernel-gfx9-generic-gfx90a-gemm_multiply_multiply-6.4-unstable-20250522.drv' failed with exit code 2
```
Add more targets?
