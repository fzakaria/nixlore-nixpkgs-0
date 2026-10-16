From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qrupdate: 1.3.0 -> 1.3.1
Date: Fri, 16 Oct 2026 23:25:48 +0000
Message-ID: <575033.patch.29a5b152f1f1@nixpkgs.nixlore.dev>
In-Reply-To: <575033@nixpkgs.nixlore.dev>
References: <575033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575033/commits/29a5b152f1f1ad2d1500796de30f63fe3aa66591
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrupdate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qr/qrupdate/package.nix b/pkgs/by-name/qr/qrupdate/package.nix
index b362bb7f2fb8..ef293c9ba37c 100644
--- a/pkgs/by-name/qr/qrupdate/package.nix
+++ b/pkgs/by-name/qr/qrupdate/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qrupdate";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "mpimd-csc";
     repo = "qrupdate-ng";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-m+Svxv2HONd37d8zP7glLw1wbo0e4zZMwsudnVZ0/HQ=";
+    hash = "sha256-0QyNAvxz1ivOCrbSyc0xNTdILMTJ+ARFCrMqstnGIFY=";
   };
 
   cmakeFlags =
