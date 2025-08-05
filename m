From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vllm: mark as broken
Date: Tue, 05 Aug 2025 13:38:34 +0000
Message-ID: <431164.patch.0aac35997c9a@nixpkgs.nixlore.dev>
In-Reply-To: <431164@nixpkgs.nixlore.dev>
References: <431164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431164/commits/0aac35997c9a51f31a210294117da29d456310b3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump: https://github.com/NixOS/nixpkgs/pull/429117
---
 pkgs/development/python-modules/vllm/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 77171c28edc0..cec9c00eadcc 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -476,5 +476,8 @@ buildPythonPackage rec {
       # find_isa
       "x86_64-darwin"
     ];
+    # ValueError: 'aimv2' is already used by a Transformers config, pick another name.
+    # Version bump ongoing in https://github.com/NixOS/nixpkgs/pull/429117
+    broken = true;
   };
 }
