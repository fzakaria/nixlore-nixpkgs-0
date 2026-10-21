From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop trevorj
Date: Wed, 21 Oct 2026 22:06:45 +0000
Message-ID: <577052.patch.da6049333451@nixpkgs.nixlore.dev>
In-Reply-To: <577052@nixpkgs.nixlore.dev>
References: <577052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577052/commits/da604933345140a505c08a84de91cc03a379091c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2017, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix      | 6 ------
 pkgs/by-name/ip/iptstate/package.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..8692ab4ce610 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30244,12 +30244,6 @@
     githubId = 28788713;
     name = "Trevor Richards";
   };
-  trevorj = {
-    email = "nix@trevor.joynson.io";
-    github = "akatrevorjay";
-    githubId = 1312290;
-    name = "Trevor Joynson";
-  };
   treyfortmuller = {
     email = "treyunofficial@gmail.com";
     github = "treyfortmuller";
diff --git a/pkgs/by-name/ip/iptstate/package.nix b/pkgs/by-name/ip/iptstate/package.nix
index 0c07ca527345..8ee1a5b39a4d 100644
--- a/pkgs/by-name/ip/iptstate/package.nix
+++ b/pkgs/by-name/ip/iptstate/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "iptstate";
     homepage = "https://github.com/jaymzh/iptstate";
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ trevorj ];
+    maintainers = [ ];
     downloadPage = "https://github.com/jaymzh/iptstate/releases";
     license = lib.licenses.zlib;
   };
