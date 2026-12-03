From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 21 -> 25
Date: Thu, 03 Dec 2026 06:17:57 +0000
Message-ID: <596925.patch.bed02d4ba3d1@nixpkgs.nixlore.dev>
In-Reply-To: <596925@nixpkgs.nixlore.dev>
References: <596925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596925/commits/bed02d4ba3d108b8a14dd8a7707f237e50bdf2d9
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/deps.json   | 4 ++--
 pkgs/by-name/gr/grayjay/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay/deps.json b/pkgs/by-name/gr/grayjay/deps.json
index 3c835bc2e51a..1785393218ce 100644
--- a/pkgs/by-name/gr/grayjay/deps.json
+++ b/pkgs/by-name/gr/grayjay/deps.json
@@ -236,8 +236,8 @@
   },
   {
     "pname": "runtime.linux-arm64.Microsoft.DotNet.ILCompiler",
-    "version": "8.0.33",
-    "hash": "sha256-Nqn16qXGa1LABaBTvTJKRQpedPPlFt4QFdakMVSQE90="
+    "version": "8.0.34",
+    "hash": "sha256-Uj69+1Jyp1460myFEVCR5OoBi1IIyzunV1L3ngsmBFY="
   },
   {
     "pname": "runtime.native.System",
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 49f9a224bc1f..9147ef6da44e 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -48,14 +48,14 @@
   unzip,
 }:
 let
-  version = "21";
+  version = "25";
   justcefVersion = "22";
   src = fetchFromGitLab {
     domain = "gitlab.futo.org";
     owner = "videostreaming";
     repo = "Grayjay.Desktop";
     tag = version;
-    hash = "sha256-R1OzQdoA2w9sl/PDXeahy8HsuzO60fIU4Pq3pqIGmXU=";
+    hash = "sha256-FKdkT/8rs//ZAGMfvuQjkyT7xqaIG5oPDVREM5H7oQk=";
     fetchSubmodules = true;
     fetchLFS = true;
   };
