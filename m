From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbec: 0.30.0 -> 0.31.0
Date: Fri, 24 Apr 2026 01:33:19 +0000
Message-ID: <512957.patch.5259c6c7bee3@nixpkgs.nixlore.dev>
In-Reply-To: <512957@nixpkgs.nixlore.dev>
References: <512957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512957/commits/5259c6c7bee30ee11663ada809954847a43ab0a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qb/qbec/package.nix b/pkgs/by-name/qb/qbec/package.nix
index 44932d649951..c43179e5466b 100644
--- a/pkgs/by-name/qb/qbec/package.nix
+++ b/pkgs/by-name/qb/qbec/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "qbec";
-  version = "0.30.0";
+  version = "0.31.0";
 
   src = fetchFromGitHub {
     owner = "splunk";
     repo = "qbec";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-9vHURoI4CwHcdL4spmERRJGz0dfPEdAMjWSRlxOs1N8=";
+    sha256 = "sha256-pdsS4jkfn64efZ2DWkP8+vrCKv09LFwDVJc/ZlPMuVc=";
   };
 
-  vendorHash = "sha256-raXRnuPu/t5opgU58MP4qiO1GcUcD976t4OmwHrLdc8=";
+  vendorHash = "sha256-LXgOkmtKyUbpohUptcvwZQvgBQBBrOaQqnktaC4FLT0=";
 
   doCheck = false;
 
