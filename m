From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimal-bootstrap.zlib: 1.3.2 -> 1.4
Date: Sat, 07 Nov 2026 15:45:37 +0000
Message-ID: <584544.patch.d9f9bbb41785@nixpkgs.nixlore.dev>
In-Reply-To: <584544@nixpkgs.nixlore.dev>
References: <584544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584544/commits/d9f9bbb41785b55258d65182bc48178dd30b9e75
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/madler/zlib/releases/tag/v1.4
diff: https://github.com/madler/zlib/compare/v1.3.2...v1.4
---
 pkgs/os-specific/linux/minimal-bootstrap/zlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/zlib/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/zlib/default.nix
index 79a87e210934..4495871be3ec 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/zlib/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/zlib/default.nix
@@ -12,11 +12,11 @@
 }:
 let
   pname = "zlib";
-  version = "1.3.2";
+  version = "1.4";
 
   src = fetchurl {
     url = "https://github.com/madler/zlib/releases/download/v${version}/zlib-${version}.tar.xz";
-    hash = "sha256-16BlR4Ok2lKdG7eTt62cMxgCCvd2Z7yuNfldDkKnkvM=";
+    hash = "sha256-TxHFEgU9e6uNnpuJveNXWt0+TFCjg7Qu9suDcDX8Wnw=";
   };
 in
 bash.runCommand "${pname}-${version}"
