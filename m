From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocl: 7.1 -> 7.2
Date: Wed, 28 Oct 2026 18:34:20 +0000
Message-ID: <579415.c6477372301@nixpkgs.nixlore.dev>
In-Reply-To: <579415@nixpkgs.nixlore.dev>
References: <579415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579415#issuecomment-6477372301
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, have you checked that the configure output shows all the LLVM bits as expected? Mostly I'm concerned about llvmspirvlib but doesn't hurt to check the llvm binary paths either. On my ubuntu setup I get:
```
-- Did NOT find usable llvm-spirv!
-- Did NOT find spirv-link!
-- found Maximum SPIRV version supported by libLLVMSPIRV: 67072
-- LLVMSPIRV library found: /usr/include/LLVMSPIRVLib | /usr/lib/x86_64-linux-gnu/libLLVMSPIRVLib.so

[...]

-- HAVE_LLVM_SPIRV: 0
-- HAVE_LLVM_SPIRV_LIB: ON
-- HAVE_LLVM_SPIRV_LIB_ERROR_HANDLING: 0

[...]

-- ENABLE_SPIRV: ON
```
