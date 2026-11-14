From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Sat, 14 Nov 2026 11:11:08 +0000
Message-ID: <571722.rc4573250916@nixpkgs.nixlore.dev>
In-Reply-To: <571722.rc4565821478@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev> <571722.rc4565821478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#discussion_r4573250916
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesh-llm-cuda/package.nix b/pkgs/by-name/me/mesh-llm-cuda/package.nix

Dropped `mesh-llm-cuda`, `mesh-llm-rocm` and `skippy-native-runtime-vulkan`; CUDA and ROCm now come from `cudaSupport` and `rocmSupport` (and Vulkan from `vulkanSupport = true`).
