From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] junixsocket-common: 2.10.1 -> 2.11.1
Date: Thu, 19 Nov 2026 13:07:21 +0000
Message-ID: <590461.patch.ccabd9e52827@nixpkgs.nixlore.dev>
In-Reply-To: <590461@nixpkgs.nixlore.dev>
References: <590461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590461/commits/ccabd9e52827ce2c7d6977b3bad3d6e9b38d53e8
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ju/junixsocket-common/package.nix        | 4 ++--
 pkgs/by-name/ju/junixsocket-mysql/package.nix         | 2 +-
 pkgs/by-name/ju/junixsocket-native-common/package.nix | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ju/junixsocket-common/package.nix b/pkgs/by-name/ju/junixsocket-common/package.nix
index 048b1c940e45..b3045989d0fb 100644
--- a/pkgs/by-name/ju/junixsocket-common/package.nix
+++ b/pkgs/by-name/ju/junixsocket-common/package.nix
@@ -6,8 +6,8 @@
 fetchMavenArtifact {
   groupId = "com.kohlschutter.junixsocket";
   artifactId = "junixsocket-common";
-  version = "2.10.1";
-  hash = "sha256-GeX3YVrSKT81Mrw/mRsxOWwRYYNOidmmqgx975OcZyk=";
+  version = "2.11.1";
+  hash = "sha256-FSaAWJo1ms1zdz4+fZ2YQgB7e4bY+OD4KOH4eoGtXWo=";
   passthru.updateScript = ./update.sh;
 
   meta = {
diff --git a/pkgs/by-name/ju/junixsocket-mysql/package.nix b/pkgs/by-name/ju/junixsocket-mysql/package.nix
index 8118f1f4ee9e..417273d25181 100644
--- a/pkgs/by-name/ju/junixsocket-mysql/package.nix
+++ b/pkgs/by-name/ju/junixsocket-mysql/package.nix
@@ -7,7 +7,7 @@ fetchMavenArtifact {
   groupId = "com.kohlschutter.junixsocket";
   artifactId = "junixsocket-mysql";
   inherit (junixsocket-common) version;
-  hash = "sha256-3xn34WCEO6lZUlnl6eKS5sITz3ihCqQWLSRKngxje30=";
+  hash = "sha256-TakO7qEpGQqcJVAhhFUVPUroLvJuD8G12T348cFzPqE=";
   meta = junixsocket-common.meta // {
     description = "MySQL Connector/J socket factory for Unix domain socket connections via junixsocket";
   };
diff --git a/pkgs/by-name/ju/junixsocket-native-common/package.nix b/pkgs/by-name/ju/junixsocket-native-common/package.nix
index e28c1f3709c5..465b43bc834c 100644
--- a/pkgs/by-name/ju/junixsocket-native-common/package.nix
+++ b/pkgs/by-name/ju/junixsocket-native-common/package.nix
@@ -8,7 +8,7 @@ fetchMavenArtifact {
   groupId = "com.kohlschutter.junixsocket";
   artifactId = "junixsocket-native-common";
   inherit (junixsocket-common) version;
-  hash = "sha256-ASbOC68c61de9ReAfU0rFLnzLwYYAgThLsc6tKdyVno=";
+  hash = "sha256-mqDbOPdrSZ42wrVue/VHLOsZrU0h6+cbJdG8gfAzYEA=";
   meta = junixsocket-common.meta // {
     description = "Binaries of the native JNI library for junixsocket for common platforms";
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
