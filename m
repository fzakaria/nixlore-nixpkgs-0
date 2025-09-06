From: "Franz Bettag" <franz@bett.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] vapor: adds fbettag as maintainer.
Date: Sat, 06 Sep 2025 00:33:58 +0000
Message-ID: <440549.patch.d9a9d7197ac6@nixpkgs.nixlore.dev>
In-Reply-To: <440549@nixpkgs.nixlore.dev>
References: <440549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440549/commits/d9a9d7197ac694024cd3f83d60cca639f4d286ce
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   | 6 ++++++
 pkgs/by-name/va/vapor/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 762e8f8f00c4..e58b0076f4ec 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8221,6 +8221,12 @@
     githubId = 7670450;
     name = "Federico Beffa";
   };
+  fbettag = {
+    email = "franz@bett.ag";
+    github = "fbettag";
+    githubId = 79918;
+    name = "Franz Bettag";
+  };
   fbergroth = {
     email = "fbergroth@gmail.com";
     github = "fbergroth";
diff --git a/pkgs/by-name/va/vapor/package.nix b/pkgs/by-name/va/vapor/package.nix
index 300fa43a3b8b..8c523db82105 100644
--- a/pkgs/by-name/va/vapor/package.nix
+++ b/pkgs/by-name/va/vapor/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://vapor.codes";
     changelog = "https://github.com/vapor/vapor/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ fbettag ];
     platforms = lib.platforms.darwin ++ lib.platforms.linux;
   };
 })
