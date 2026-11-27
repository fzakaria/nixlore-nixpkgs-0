From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changedetection-io: 0.70.3 -> 0.70.4
Date: Fri, 27 Nov 2026 04:36:31 +0000
Message-ID: <593964.patch.0e649fc7a77d@nixpkgs.nixlore.dev>
In-Reply-To: <593964@nixpkgs.nixlore.dev>
References: <593964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593964/commits/0e649fc7a77d7b7f860b062eab644b29f428cc8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/changedetection-io/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
index 93272eeaca88..4a9820b98737 100644
--- a/pkgs/by-name/ch/changedetection-io/package.nix
+++ b/pkgs/by-name/ch/changedetection-io/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "changedetection-io";
-  version = "0.70.3";
+  version = "0.70.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dgtlmoon";
     repo = "changedetection.io";
     tag = finalAttrs.version;
-    hash = "sha256-Y+Fmhyj3jAisMNkp7p1baKt246v+T1Uw5JXfStNOQyQ=";
+    hash = "sha256-qz7fnFE2Hj7EAbX5pArkEvb1FDJg3g/U/DXNHXZKVjc=";
   };
 
   build-system = with python3Packages; [ setuptools ];
