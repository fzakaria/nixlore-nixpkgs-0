From: "arduano" <leonid.shchurov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gyroflow: update lens profiles to v36
Date: Fri, 02 Jan 2026 10:34:43 +0000
Message-ID: <476199.patch.bf35689eb877@nixpkgs.nixlore.dev>
In-Reply-To: <476199@nixpkgs.nixlore.dev>
References: <476199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476199/commits/bf35689eb8779105387eb1c2fb9f061d3e8f1de3
X-GitHub-Login: arduano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gy/gyroflow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gy/gyroflow/package.nix b/pkgs/by-name/gy/gyroflow/package.nix
index 0b858f385e33..f3db838c18c9 100644
--- a/pkgs/by-name/gy/gyroflow/package.nix
+++ b/pkgs/by-name/gy/gyroflow/package.nix
@@ -19,8 +19,8 @@ let
   lens-profiles = fetchFromGitHub {
     owner = "gyroflow";
     repo = "lens_profiles";
-    tag = "v19";
-    hash = "sha256-8R2mMqKxzoa5Sfqxs8pcfwUfo1PQKSrnM+60Ri3wiXY=";
+    tag = "v36";
+    hash = "sha256-JjH7cGT9hzB9pv0W6FUPaejkiUj357IM2siJNrSHiYY=";
   };
 in
 rustPlatform.buildRustPackage rec {
