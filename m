From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vllm: mark cuda support as broken
Date: Mon, 17 Aug 2026 08:03:08 +0000
Message-ID: <553566.patch.c5411bdcfc06@nixpkgs.nixlore.dev>
In-Reply-To: <553566@nixpkgs.nixlore.dev>
References: <553566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553566/commits/c5411bdcfc066787f5ba1e663c5e6823608c797d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 1c8003a51e0a..4532e02fe87b 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -711,5 +711,6 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
       #   RISC-V support.
       "aarch64-darwin"
     ];
+    broken = cudaSupport;
   };
 })
