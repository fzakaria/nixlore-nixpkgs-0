From: "Adam Rizkalla" <ajarizzo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add arizzo35
Date: Thu, 18 Jun 2026 01:25:14 +0000
Message-ID: <532843.patch.776c81581054@nixpkgs.nixlore.dev>
In-Reply-To: <532843@nixpkgs.nixlore.dev>
References: <532843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532843/commits/776c81581054cc00aab5be73f7d56d39bd52c8a6
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Adam Rizkalla <ajarizzo@gmail.com>
---
 maintainers/maintainer-list.nix                         | 6 ++++++
 pkgs/by-name/ca/cargo-unused-workspace-deps/package.nix | 4 +++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fb8460644d88..c6a8d1a89b42 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2266,6 +2266,12 @@
     githubId = 1296771;
     name = "Anders Riutta";
   };
+  arizzo35 = {
+    email = "ajarizzo@gmail.com";
+    github = "ARizzo35";
+    githubId = 1613675;
+    name = "Adam Rizkalla";
+  };
   arjan-s = {
     email = "github@anymore.nl";
     github = "arjan-s";
diff --git a/pkgs/by-name/ca/cargo-unused-workspace-deps/package.nix b/pkgs/by-name/ca/cargo-unused-workspace-deps/package.nix
index 48badca88154..e4e380b681c0 100644
--- a/pkgs/by-name/ca/cargo-unused-workspace-deps/package.nix
+++ b/pkgs/by-name/ca/cargo-unused-workspace-deps/package.nix
@@ -24,6 +24,8 @@ rustPlatform.buildRustPackage {
     mainProgram = "cargo-unused-workspace-deps";
     homepage = "https://github.com/JarredAllen/cargo-unused-workspace-deps";
     license = lib.licenses.gpl3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      arizzo35
+    ];
   };
 }
