From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caf: 1.1.0 -> 1.2.0
Date: Fri, 25 Sep 2026 15:39:49 +0000
Message-ID: <566893.patch.44f8bc999c65@nixpkgs.nixlore.dev>
In-Reply-To: <566893@nixpkgs.nixlore.dev>
References: <566893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566893/commits/44f8bc999c65a3a26cbcdc166d4f8b4d524c4720
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/caf/package.nix b/pkgs/by-name/ca/caf/package.nix
index 7b045f2a5408..26fe4562159c 100644
--- a/pkgs/by-name/ca/caf/package.nix
+++ b/pkgs/by-name/ca/caf/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "actor-framework";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "actor-framework";
     repo = "actor-framework";
     tag = finalAttrs.version;
-    hash = "sha256-opQaRMjEgPS78wPSFRIWb5kkxcQMuAb7aAa/93LKqpo=";
+    hash = "sha256-cJM39u1pa6y1Au7wq1T1WSgbaaevRGD7rD+s9EZ1XNI=";
   };
 
   nativeBuildInputs = [ cmake ];
