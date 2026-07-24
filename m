From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matomo: 5.10.0 -> 5.12.0
Date: Fri, 24 Jul 2026 10:02:27 +0000
Message-ID: <545184.patch.37d6a04f0ebc@nixpkgs.nixlore.dev>
In-Reply-To: <545184@nixpkgs.nixlore.dev>
References: <545184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545184/commits/37d6a04f0ebcce7559baedc5bf77c19393a43ff5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93c5137c1cff0645d70a11ebdf9ad5fa53fff58a)
---
 pkgs/by-name/ma/matomo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index 50b6fea94708..6315cfc0bd2e 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "matomo";
-  version = "5.10.0";
+  version = "5.12.0";
 
   src = fetchurl {
     url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-i7nRQRY2gAzMQmRNGaksq4B516MsQuXQZbzlEUWEsQw=";
+    hash = "sha256-yiQUXb9yGgJ8PFOL1tyXtXEmgCviaqCtN0DwxKcGZV0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
