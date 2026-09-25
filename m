From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libewf-legacy: 20140816 -> 20140817
Date: Fri, 25 Sep 2026 07:52:37 +0000
Message-ID: <566752.patch.428bf98a5773@nixpkgs.nixlore.dev>
In-Reply-To: <566752@nixpkgs.nixlore.dev>
References: <566752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566752/commits/428bf98a5773879292cb67ac8825503632d282a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libewf-legacy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libewf-legacy/package.nix b/pkgs/by-name/li/libewf-legacy/package.nix
index 386142d8c30a..ab30b92f9dc4 100644
--- a/pkgs/by-name/li/libewf-legacy/package.nix
+++ b/pkgs/by-name/li/libewf-legacy/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libewf-legacy";
-  version = "20140816";
+  version = "20140817";
 
   src = fetchurl {
     url = "https://github.com/libyal/libewf-legacy/releases/download/${finalAttrs.version}/libewf-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ay0Hj7OGFnm6g5Qv6lHp5gKcN+wuoMN/V0QlbW9wJak=";
+    hash = "sha256-bbvv5o6RMkPcAAudqvWfKT4zwjQAJPffsUTxrZCwZUQ=";
   };
 
   nativeBuildInputs = [ pkg-config ];
