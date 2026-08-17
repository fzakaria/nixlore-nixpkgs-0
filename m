From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prow: 0-unstable-2026-08-08 -> 0-unstable-2026-12-03
Date: Mon, 17 Aug 2026 05:17:58 +0000
Message-ID: <553526.patch.a0f91472e49f@nixpkgs.nixlore.dev>
In-Reply-To: <553526@nixpkgs.nixlore.dev>
References: <553526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553526/commits/a0f91472e49fc27573f6165e95a7b83ff19cfe1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prow/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prow/package.nix b/pkgs/by-name/pr/prow/package.nix
index 560b0949c634..43014b6cb61e 100644
--- a/pkgs/by-name/pr/prow/package.nix
+++ b/pkgs/by-name/pr/prow/package.nix
@@ -8,18 +8,18 @@
 
 buildGoModule rec {
   pname = "prow";
-  version = "0-unstable-2026-08-08";
-  rev = "d06078952878afaf40df8696be3199ecc85e4837";
+  version = "0-unstable-2026-12-03";
+  rev = "fa643d884f728be7ff9b4bd1ac37d98599ad8035";
 
   src = fetchFromGitHub {
     inherit rev;
 
     owner = "kubernetes-sigs";
     repo = "prow";
-    hash = "sha256-9RKtVIOrx08ZZWPZDH6sB7/KeLIr2kcpuBxZcBdCgSg=";
+    hash = "sha256-qTUvoNLT6GjLyKSQD6uD2JMI+aWX2mK2a4tOozGqZaU=";
   };
 
-  vendorHash = "sha256-T0j9jkxussq1JzsiRjvBSrho+pmn+8KlsImI2hZWlyM=";
+  vendorHash = "sha256-EwaxNaxJ29MhsaKJudht5gosCNkk2eXK0BQ4qNCEG/I=";
 
   # doCheck = false;
 
