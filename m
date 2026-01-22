From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp-cuda: add cuda specific derivation
Date: Thu, 22 Jan 2026 15:43:41 +0000
Message-ID: <482720.patch.2c54f3a139a2@nixpkgs.nixlore.dev>
In-Reply-To: <482720@nixpkgs.nixlore.dev>
References: <482720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482720/commits/2c54f3a139a2e3c5a4570c55c4419a16eb260908
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp-cuda/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/ll/llama-cpp-cuda/package.nix

diff --git a/pkgs/by-name/ll/llama-cpp-cuda/package.nix b/pkgs/by-name/ll/llama-cpp-cuda/package.nix
new file mode 100644
index 000000000000..e39b9a68b407
--- /dev/null
+++ b/pkgs/by-name/ll/llama-cpp-cuda/package.nix
@@ -0,0 +1,3 @@
+{ llama-cpp }:
+
+llama-cpp.override { cudaSupport = true; }
