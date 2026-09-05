From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp-{cuda,rocm,vulkan}: add nixpkgs-update: no auto update
Date: Sat, 05 Sep 2026 18:30:48 +0000
Message-ID: <560290.patch.a5c9c7bec072@nixpkgs.nixlore.dev>
In-Reply-To: <560290@nixpkgs.nixlore.dev>
References: <560290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560290/commits/a5c9c7bec072faba71fe8153a2524b346e2db751
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just `llama-cpp` itself should be updated instead.

Prevents PRs like:
https://github.com/NixOS/nixpkgs/pull/560287
https://github.com/NixOS/nixpkgs/pull/560286

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ll/llama-cpp-cuda/package.nix   | 1 +
 pkgs/by-name/ll/llama-cpp-rocm/package.nix   | 1 +
 pkgs/by-name/ll/llama-cpp-vulkan/package.nix | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/by-name/ll/llama-cpp-cuda/package.nix b/pkgs/by-name/ll/llama-cpp-cuda/package.nix
index e39b9a68b407..cc14340ee194 100644
--- a/pkgs/by-name/ll/llama-cpp-cuda/package.nix
+++ b/pkgs/by-name/ll/llama-cpp-cuda/package.nix
@@ -1,3 +1,4 @@
 { llama-cpp }:
 
+# nixpkgs-update: no auto update
 llama-cpp.override { cudaSupport = true; }
diff --git a/pkgs/by-name/ll/llama-cpp-rocm/package.nix b/pkgs/by-name/ll/llama-cpp-rocm/package.nix
index a539c63b8203..66f02931f03c 100644
--- a/pkgs/by-name/ll/llama-cpp-rocm/package.nix
+++ b/pkgs/by-name/ll/llama-cpp-rocm/package.nix
@@ -1,3 +1,4 @@
 { llama-cpp }:
 
+# nixpkgs-update: no auto update
 llama-cpp.override { rocmSupport = true; }
diff --git a/pkgs/by-name/ll/llama-cpp-vulkan/package.nix b/pkgs/by-name/ll/llama-cpp-vulkan/package.nix
index 39ff8a5dfdfd..0b21eae5f0f2 100644
--- a/pkgs/by-name/ll/llama-cpp-vulkan/package.nix
+++ b/pkgs/by-name/ll/llama-cpp-vulkan/package.nix
@@ -1,3 +1,4 @@
 { llama-cpp }:
 
+# nixpkgs-update: no auto update
 llama-cpp.override { vulkanSupport = true; }
