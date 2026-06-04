From: "Nanami Nakano" <64841155+NanamiNakano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antidote: add NanamiNakano as maintainer
Date: Thu, 04 Jun 2026 13:21:37 +0000
Message-ID: <527969.patch.cb41a3024156@nixpkgs.nixlore.dev>
In-Reply-To: <527969@nixpkgs.nixlore.dev>
References: <527969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527969/commits/cb41a30241568cc086a39724d7d24f50e9cfb829
X-GitHub-Login: NanamiNakano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 5 +++++
 pkgs/by-name/an/antidote/package.nix | 5 ++++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 432d30001b6e..fc0c8d8748f6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19155,6 +19155,11 @@
     githubId = 1222539;
     name = "Roman Naumann";
   };
+  NanamiNakano = {
+    name = "Nanami Nakano";
+    github = "NanamiNakano";
+    githubId = 64841155;
+  };
   nanotwerp = {
     email = "nanotwerp@gmail.com";
     github = "nanotwerp";
diff --git a/pkgs/by-name/an/antidote/package.nix b/pkgs/by-name/an/antidote/package.nix
index f18d2d82749a..30e6218819f0 100644
--- a/pkgs/by-name/an/antidote/package.nix
+++ b/pkgs/by-name/an/antidote/package.nix
@@ -32,7 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Zsh plugin manager made from the ground up thinking about performance";
     homepage = "https://getantidote.github.io/";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.hitsmaxft ];
+    maintainers = with lib.maintainers; [
+      hitsmaxft
+      NanamiNakano
+    ];
     platforms = lib.platforms.all;
   };
 })
