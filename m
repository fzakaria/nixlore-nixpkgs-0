From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsrx: 1.0.2 -> 1.0.3
Date: Fri, 23 Oct 2026 20:53:18 +0000
Message-ID: <578045.patch.fa1723f7f16e@nixpkgs.nixlore.dev>
In-Reply-To: <578045@nixpkgs.nixlore.dev>
References: <578045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578045/commits/fa1723f7f16ef17c3f5b90bca9eda500b715ac7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsrx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fs/fsrx/package.nix b/pkgs/by-name/fs/fsrx/package.nix
index 840774ed52fd..e752757531eb 100644
--- a/pkgs/by-name/fs/fsrx/package.nix
+++ b/pkgs/by-name/fs/fsrx/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fsrx";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "jrnxf";
     repo = "fsrx";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-hzfpjunP20WCt3erYu7AO7A3nz+UMKdFzWUA5jASbVA=";
+    sha256 = "sha256-4tepUeNAMeIArxXt5BEJbOivwXA5B53QheWP93yxW0A=";
   };
 
-  cargoHash = "sha256-hOE05t3gjul7uOt14vr5hAmGHTPgxJk7EOKJhZ4XgCo=";
+  cargoHash = "sha256-AnpMpfPLeL3ztSkfPqYvERyh4D397gcvlk45A+fE0aU=";
 
   passthru = {
     tests.version = testers.testVersion {
