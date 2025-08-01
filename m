From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parallel-launcher: 8.2.1 -> 8.3.0
Date: Fri, 01 Aug 2025 08:56:48 +0000
Message-ID: <430061.patch.559890037c0c@nixpkgs.nixlore.dev>
In-Reply-To: <430061@nixpkgs.nixlore.dev>
References: <430061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430061/commits/559890037c0c5f4654c909a2cc449bfb2f94b3d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parallel-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parallel-launcher/package.nix b/pkgs/by-name/pa/parallel-launcher/package.nix
index 15cfbc3bbab7..babe4a9c08d5 100644
--- a/pkgs/by-name/pa/parallel-launcher/package.nix
+++ b/pkgs/by-name/pa/parallel-launcher/package.nix
@@ -52,13 +52,13 @@ stdenv.mkDerivation (
   in
   {
     pname = "parallel-launcher";
-    version = "8.2.1"; # Check ./parallel-n64-next.nix for updates when updating, too
+    version = "8.3.0"; # Check ./parallel-n64-next.nix for updates when updating, too
 
     src = fetchFromGitLab {
       owner = "parallel-launcher";
       repo = "parallel-launcher";
       tag = reformatVersion finalAttrs.version;
-      hash = "sha256-1fPbgpTTfXkhVRBFnNzeNGUzEkLvurBcJQlAhL7Fp6c=";
+      hash = "sha256-Zp/QTPREfpOG0zgnP1Lg5FgT9u+OEhoqBgnxWMu451A=";
     };
 
     patches =
