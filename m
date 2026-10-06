From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] qrupdate: 1.2.0 -> 1.3.0
Date: Tue, 06 Oct 2026 16:47:09 +0000
Message-ID: <570937.patch.53a45fb22136@nixpkgs.nixlore.dev>
In-Reply-To: <570937@nixpkgs.nixlore.dev>
References: <570937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570937/commits/53a45fb22136a4c2acdecb1a2be1a018fc53effe
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrupdate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qr/qrupdate/package.nix b/pkgs/by-name/qr/qrupdate/package.nix
index 70bf3aedb09f..f7851bf34926 100644
--- a/pkgs/by-name/qr/qrupdate/package.nix
+++ b/pkgs/by-name/qr/qrupdate/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qrupdate";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "mpimd-csc";
     repo = "qrupdate-ng";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-d5bc9JJOM3Tn41yZfqq3/rPMqZQxxICJo49oELSwxjc=";
+    hash = "sha256-m+Svxv2HONd37d8zP7glLw1wbo0e4zZMwsudnVZ0/HQ=";
   };
 
   cmakeFlags =
