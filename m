From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpp-utilities: 5.37.0 -> 5.38.0
Date: Wed, 09 Dec 2026 09:49:01 +0000
Message-ID: <599773.patch.22ce6856b3b4@nixpkgs.nixlore.dev>
In-Reply-To: <599773@nixpkgs.nixlore.dev>
References: <599773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599773/commits/22ce6856b3b4dbf13a80c733a231eaabde8e92ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpp-utilities/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cpp-utilities/package.nix b/pkgs/by-name/cp/cpp-utilities/package.nix
index a0955c3c2a98..8681cf8a24c2 100644
--- a/pkgs/by-name/cp/cpp-utilities/package.nix
+++ b/pkgs/by-name/cp/cpp-utilities/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cpp-utilities";
-  version = "5.37.0";
+  version = "5.38.0";
 
   src = fetchFromGitHub {
     owner = "Martchus";
     repo = "cpp-utilities";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/1YkxIS23YAhzrBJouZAJkOIHe/kaT5R3R+tHEDMuLk=";
+    hash = "sha256-nUfxmodqtcyHqz4yKog1zG6WEaPrkNdlMQl/mTcZAGk=";
   };
 
   nativeBuildInputs = [ cmake ];
