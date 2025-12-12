From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multitime: 1.4 -> 1.5
Date: Fri, 12 Dec 2025 00:45:43 +0000
Message-ID: <470025.patch.8b19ef93a7de@nixpkgs.nixlore.dev>
In-Reply-To: <470025@nixpkgs.nixlore.dev>
References: <470025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470025/commits/8b19ef93a7dee19e067f117dbac4fd48d04287cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multitime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/multitime/package.nix b/pkgs/by-name/mu/multitime/package.nix
index 378f8731eed7..6447521edbd0 100644
--- a/pkgs/by-name/mu/multitime/package.nix
+++ b/pkgs/by-name/mu/multitime/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "multitime";
-  version = "1.4";
+  version = "1.5";
 
   src = fetchFromGitHub {
     owner = "ltratt";
     repo = "multitime";
     rev = "multitime-${version}";
-    sha256 = "1p6m4gyy6dw7nxnpsk32qiijagmiq9vwch0fbc25qvmybwqp8qc0";
+    sha256 = "sha256-oLtBUJbu+tVhzsUv+toz2oLeXCVLYKHQXUNsqpCZBGc=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
