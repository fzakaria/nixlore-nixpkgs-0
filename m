From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collector: 0-unstable-2026-02-04 -> 0-unstable-2026-04-17
Date: Tue, 21 Apr 2026 04:30:32 +0000
Message-ID: <511975.patch.9338f059a57d@nixpkgs.nixlore.dev>
In-Reply-To: <511975@nixpkgs.nixlore.dev>
References: <511975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511975/commits/9338f059a57dda74b4045c53da3a9bb3ce24f014
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/collector/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/collector/package.nix b/pkgs/by-name/co/collector/package.nix
index 3c34cb813562..c634572d14dc 100644
--- a/pkgs/by-name/co/collector/package.nix
+++ b/pkgs/by-name/co/collector/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "collector";
-  version = "0-unstable-2026-02-04";
+  version = "0-unstable-2026-04-17";
 
   src = fetchFromGitHub {
     owner = "mijorus";
     repo = "collector";
-    rev = "c5d0f547f6eb31f1f17490cf412d9bcaf7c30d43";
-    hash = "sha256-ow228VINpSlIv1fVc/YqD7ZT84hNCOFFG0FAXQVDtRs=";
+    rev = "c40da4053d0274cfc3d99d0a1a3ad0935a664a34";
+    hash = "sha256-qAOcVGy9ExeitllGOZTqHQ1QnPK+2u4tPmhnwXUqHH0=";
   };
 
   nativeBuildInputs = [
