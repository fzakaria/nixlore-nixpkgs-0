From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-firestore: update based on releases, not tags
Date: Wed, 25 Nov 2026 23:01:03 +0000
Message-ID: <593330.patch.5ce2b2b58d7d@nixpkgs.nixlore.dev>
In-Reply-To: <593330@nixpkgs.nixlore.dev>
References: <593330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593330/commits/5ce2b2b58d7d276b90a82c39b70f9a8325e3a95a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-firestore/default.nix            | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/google-cloud-firestore/default.nix b/pkgs/development/python-modules/google-cloud-firestore/default.nix
index 6a2d9ba0f33f..77967e52b7c6 100644
--- a/pkgs/development/python-modules/google-cloud-firestore/default.nix
+++ b/pkgs/development/python-modules/google-cloud-firestore/default.nix
@@ -98,6 +98,7 @@ buildPythonPackage (finalAttrs: {
       extraArgs = [
         "--version-regex"
         "google-cloud-firestore-v(.*)"
+        "--use-github-releases"
       ];
     };
   };
