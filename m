From: "Nikolaos Karaolidis" <nick@karaolidis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: add karaolidis
Date: Thu, 19 Feb 2026 23:28:05 +0000
Message-ID: <492299.patch.b5493d1a2e3b@nixpkgs.nixlore.dev>
In-Reply-To: <492299@nixpkgs.nixlore.dev>
References: <492299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492299/commits/b5493d1a2e3b59dd3ea9d34a167cd1348354f60b
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nikolaos Karaolidis <nick@karaolidis.com>
---
 maintainers/maintainer-list.nix    | 6 ++++++
 pkgs/by-name/li/lidarr/package.nix | 5 ++++-
 pkgs/by-name/ra/radarr/package.nix | 1 +
 pkgs/by-name/so/sonarr/package.nix | 1 +
 4 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a133d8c1901b..f768744c928c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13561,6 +13561,12 @@
     github = "karantan";
     githubId = 7062631;
   };
+  karaolidis = {
+    name = "Nikolaos Karaolidis";
+    email = "nick@karaolidis.com";
+    github = "karaolidis";
+    githubId = 46189100;
+  };
   KarlJoad = {
     email = "karl@hallsby.com";
     github = "KarlJoad";
diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
index 4af0149852d1..e21ab48833c2 100644
--- a/pkgs/by-name/li/lidarr/package.nix
+++ b/pkgs/by-name/li/lidarr/package.nix
@@ -165,7 +165,10 @@ buildDotnetModule {
     homepage = "https://lidarr.audio";
     changelog = "https://github.com/Lidarr/Lidarr/releases/tag/v${version}";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ramonacat ];
+    maintainers = with lib.maintainers; [
+      ramonacat
+      karaolidis
+    ];
     mainProgram = "Lidarr";
     # platforms inherited from dotnet-sdk.
   };
diff --git a/pkgs/by-name/ra/radarr/package.nix b/pkgs/by-name/ra/radarr/package.nix
index 90f60bb6d22c..2d56b03d11b5 100644
--- a/pkgs/by-name/ra/radarr/package.nix
+++ b/pkgs/by-name/ra/radarr/package.nix
@@ -196,6 +196,7 @@ buildDotnetModule {
     maintainers = with lib.maintainers; [
       purcell
       nyanloutre
+      karaolidis
     ];
     mainProgram = "Radarr";
     # platforms inherited from dotnet-sdk.
diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index 7f02dd96c94d..7e4e03b2b966 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -199,6 +199,7 @@ buildDotnetModule {
       purcell
       tie
       niklaskorz
+      karaolidis
     ];
     mainProgram = "Sonarr";
     # platforms inherited from dotnet-sdk.
