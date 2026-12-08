From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-firestore: 2.34.1 -> 2.34.2
Date: Tue, 08 Dec 2026 21:19:59 +0000
Message-ID: <599572.patch.b979ddc1285a@nixpkgs.nixlore.dev>
In-Reply-To: <599572@nixpkgs.nixlore.dev>
References: <599572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599572/commits/b979ddc1285a87008b06f465503e29886296545e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-firestore/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-firestore/default.nix b/pkgs/development/python-modules/google-cloud-firestore/default.nix
index 77967e52b7c6..1a63a94c1a84 100644
--- a/pkgs/development/python-modules/google-cloud-firestore/default.nix
+++ b/pkgs/development/python-modules/google-cloud-firestore/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-firestore";
-  version = "2.34.1";
+  version = "2.34.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-cloud-firestore-v${finalAttrs.version}";
-    hash = "sha256-3mW9h+eIJbSqhWM/AHeGb+AKK2SH+rNXU/JKDmkXlWc=";
+    hash = "sha256-mfJfy5CVIHdLu9vkim5q6hoLvE/kWJc4CvaC6GCYN9I=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-firestore";
