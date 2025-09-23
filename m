From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop x3ro
Date: Tue, 23 Sep 2025 08:41:12 +0000
Message-ID: <445459.patch.c35bb0e9914a@nixpkgs.nixlore.dev>
In-Reply-To: <445459@nixpkgs.nixlore.dev>
References: <445459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445459/commits/c35bb0e9914ac3cb65ae7a8f8a2cb130a65863df
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2022, not part of the GitHub org.
---
 maintainers/maintainer-list.nix          | 6 ------
 pkgs/by-name/ks/ksnip/package.nix        | 1 -
 pkgs/by-name/li/linux-router/package.nix | 1 -
 3 files changed, 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 09ca05897dba..1352e1703573 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28051,12 +28051,6 @@
     github = "x123";
     githubId = 5481629;
   };
-  x3ro = {
-    name = "^x3ro";
-    email = "nix@x3ro.dev";
-    github = "x3rAx";
-    githubId = 2268851;
-  };
   x807x = {
     name = "x807x";
     email = "s10855168@gmail.com";
diff --git a/pkgs/by-name/ks/ksnip/package.nix b/pkgs/by-name/ks/ksnip/package.nix
index bcc93b06418a..a06b8e76337f 100644
--- a/pkgs/by-name/ks/ksnip/package.nix
+++ b/pkgs/by-name/ks/ksnip/package.nix
@@ -77,7 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
       - Many configuration options.
     '';
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ x3ro ];
     platforms = lib.platforms.linux;
     mainProgram = "ksnip";
   };
diff --git a/pkgs/by-name/li/linux-router/package.nix b/pkgs/by-name/li/linux-router/package.nix
index ba90165b2404..fdf46e17a5e0 100644
--- a/pkgs/by-name/li/linux-router/package.nix
+++ b/pkgs/by-name/li/linux-router/package.nix
@@ -108,7 +108,6 @@ stdenv.mkDerivation rec {
     '';
     changelog = "https://github.com/garywill/linux-router/releases/tag/${version}";
     license = lib.licenses.lgpl21Only;
-    maintainers = with lib.maintainers; [ x3ro ];
     platforms = lib.platforms.linux;
     mainProgram = "lnxrouter";
   };
