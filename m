From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fast-resume: 2.15.2 -> 2.17.0
Date: Sat, 05 Dec 2026 08:56:45 +0000
Message-ID: <597851.patch.ef5a771779b7@nixpkgs.nixlore.dev>
In-Reply-To: <597851@nixpkgs.nixlore.dev>
References: <597851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597851/commits/ef5a771779b7675699e82e2fc1edd6b362a06c2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast-resume/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fast-resume/package.nix b/pkgs/by-name/fa/fast-resume/package.nix
index eeede2765d9e..edc47586bdc7 100644
--- a/pkgs/by-name/fa/fast-resume/package.nix
+++ b/pkgs/by-name/fa/fast-resume/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fast-resume";
-  version = "2.15.2";
+  version = "2.17.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "angristan";
     repo = "fast-resume";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gTpFuWg0dbcjdDfxbxp/GWvxiSgPHc4QuIPKBGdDXlU=";
+    hash = "sha256-ghZTbo1sniEdsBPDBJUOQ8tUIzTDhq7SleqRxmRDWYo=";
   };
 
-  cargoHash = "sha256-8essPA70vlocOxHJK0i9doojtfmyJ5R6TKP12nzZpoo=";
+  cargoHash = "sha256-qikgcGhL/DYUYWI2dqulk8qAL0jzkwKCetLLsvYANB4=";
 
   nativeBuildInputs = [
     pkg-config
