From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudatext-gtk: 1.235.1.0 -> 1.236.0.3
Date: Thu, 20 Aug 2026 19:09:15 +0000
Message-ID: <554789.patch.e291cf489b40@nixpkgs.nixlore.dev>
In-Reply-To: <554789@nixpkgs.nixlore.dev>
References: <554789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554789/commits/e291cf489b40a4ad284815a881f747893d9d5934
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cudatext/deps.json   | 20 ++++++++++----------
 pkgs/by-name/cu/cudatext/package.nix |  4 ++--
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/cu/cudatext/deps.json b/pkgs/by-name/cu/cudatext/deps.json
index 03107f2a5a9e..91fcfcf99d44 100644
--- a/pkgs/by-name/cu/cudatext/deps.json
+++ b/pkgs/by-name/cu/cudatext/deps.json
@@ -11,28 +11,28 @@
   },
   "ATFlatControls": {
     "owner": "Alexey-T",
-    "rev": "2026.07.13",
-    "hash": "sha256-6SEQ3WLXHlxze+8Ob/TEA4MJT7Ow1kE1Ti7qL19fwrA="
+    "rev": "2026.07.29",
+    "hash": "sha256-X/OQBenh+MC0e7gWQp/AVlyJH+evMFUMH0347GfI6l4="
   },
   "ATSynEdit": {
     "owner": "Alexey-T",
-    "rev": "2026.06.24",
-    "hash": "sha256-mjvWki4rUSvSYCmqM2eLDwbsKHkSSnq4noZYJDby1rY="
+    "rev": "2026.08.19",
+    "hash": "sha256-fE5OoE69cK+7Ya1JMcDLAPMf+6PZcxjKda9yLGw1MIU="
   },
   "ATSynEdit_Cmp": {
     "owner": "Alexey-T",
-    "rev": "2025.02.15",
-    "hash": "sha256-mCb2112u5cQOsGpJdgJKZnDsAQs5p5+rSINTs4BaQeQ="
+    "rev": "2026.08.19",
+    "hash": "sha256-eMYAphKE3+ezGETm+r0eHWGXXZ5Eqcbo8AsLAyXKrLk="
   },
   "EControl": {
     "owner": "Alexey-T",
-    "rev": "2026.07.18",
-    "hash": "sha256-my3FmW/1wIh639GxMvnmrc8whLnqHPQaSG6U1tSyPEs="
+    "rev": "2026.08.07",
+    "hash": "sha256-7yWFmVjME56xgDa1kVAlZ1dInaMX47MSUcfbClhmTxs="
   },
   "ATSynEdit_Ex": {
     "owner": "Alexey-T",
-    "rev": "2026.07.08",
-    "hash": "sha256-mwFBB75vSCLiL1XQ0yR/Tf9ykTevdyAIYtYnusF77T0="
+    "rev": "2026.08.03",
+    "hash": "sha256-00OWPJv8AucoZtwPstVQFhDsPV5Gu0ipCiBtWHiYw2A="
   },
   "Python-for-Lazarus": {
     "owner": "Alexey-T",
diff --git a/pkgs/by-name/cu/cudatext/package.nix b/pkgs/by-name/cu/cudatext/package.nix
index 85e02a9d6aa7..ffc984515671 100644
--- a/pkgs/by-name/cu/cudatext/package.nix
+++ b/pkgs/by-name/cu/cudatext/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cudatext";
-  version = "1.235.1.0";
+  version = "1.236.0.3";
 
   src = fetchFromGitHub {
     owner = "Alexey-T";
     repo = "CudaText";
     tag = finalAttrs.version;
-    hash = "sha256-9W0DlQfPbSJPFz7+ExbfFeYWc7IKsvvcjY0/3X6j0ys=";
+    hash = "sha256-oVPe2VyVmIdKlL+QnRPGQBUlcj1FcKPBAziJRn+us0c=";
   };
 
   patches = [ ./proc_globdata.patch ];
