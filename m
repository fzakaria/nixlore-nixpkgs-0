From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] maintainers: drop peterromfeldhk
Date: Tue, 25 Nov 2025 18:48:28 +0000
Message-ID: <465018.patch.8653d8f15cda@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/8653d8f15cda5ef5f0b11c38ec73a94b6bae7780
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2023. Added a package in February 2025, but other than
that never reacts to maintainer pings.
---
 maintainers/maintainer-list.nix                             | 6 ------
 pkgs/by-name/co/cocoapods/package.nix                       | 3 ---
 pkgs/by-name/el/elasticmq-server-bin/package.nix            | 1 -
 pkgs/by-name/fa/fastlane/package.nix                        | 1 -
 pkgs/by-name/in/infra/package.nix                           | 1 -
 pkgs/by-name/ja/jazzy/package.nix                           | 1 -
 pkgs/by-name/ku/kubent/package.nix                          | 1 -
 pkgs/by-name/pl/pluto/package.nix                           | 1 -
 pkgs/by-name/so/sonar-scanner-cli/package.nix               | 1 -
 pkgs/by-name/tf/tfsec/package.nix                           | 1 -
 pkgs/by-name/vc/vcluster/package.nix                        | 1 -
 .../python-modules/azure-containerregistry/default.nix      | 1 -
 .../python-modules/django-webpack-loader/default.nix        | 1 -
 pkgs/development/python-modules/minio/default.nix           | 1 -
 .../python-modules/pysigma-backend-loki/default.nix         | 1 -
 pkgs/development/python-modules/python-logstash/default.nix | 1 -
 pkgs/development/python-modules/yubico-client/default.nix   | 1 -
 pkgs/tools/admin/pulumi-bin/default.nix                     | 1 -
 18 files changed, 25 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3a9bbdb7e2be..e37ee28d1496 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20209,12 +20209,6 @@
     githubId = 722550;
     name = "Peter Hoeg";
   };
-  peterromfeldhk = {
-    email = "peter.romfeld.hk@gmail.com";
-    github = "peterromfeldhk";
-    githubId = 5515707;
-    name = "Peter Romfeld";
-  };
   petersjt014 = {
     email = "petersjt014@gmail.com";
     github = "petersjt014";
diff --git a/pkgs/by-name/co/cocoapods/package.nix b/pkgs/by-name/co/cocoapods/package.nix
index ced83c48468e..15ccdd258167 100644
--- a/pkgs/by-name/co/cocoapods/package.nix
+++ b/pkgs/by-name/co/cocoapods/package.nix
@@ -21,9 +21,6 @@ bundlerApp {
     homepage = "https://github.com/CocoaPods/CocoaPods";
     license = licenses.mit;
     platforms = platforms.darwin;
-    maintainers = with maintainers; [
-      peterromfeldhk
-    ];
     mainProgram = "pod";
   };
 }
diff --git a/pkgs/by-name/el/elasticmq-server-bin/package.nix b/pkgs/by-name/el/elasticmq-server-bin/package.nix
index 5490d46aced7..4086398b20e8 100644
--- a/pkgs/by-name/el/elasticmq-server-bin/package.nix
+++ b/pkgs/by-name/el/elasticmq-server-bin/package.nix
@@ -49,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ peterromfeldhk ];
     mainProgram = "elasticmq-server";
   };
 })
diff --git a/pkgs/by-name/fa/fastlane/package.nix b/pkgs/by-name/fa/fastlane/package.nix
index ef7b6ed16eed..e646f53b47d8 100644
--- a/pkgs/by-name/fa/fastlane/package.nix
+++ b/pkgs/by-name/fa/fastlane/package.nix
@@ -24,7 +24,6 @@ bundlerApp {
     homepage = "https://fastlane.tools/";
     license = licenses.mit;
     maintainers = with maintainers; [
-      peterromfeldhk
       nicknovitski
       shahrukh330
     ];
diff --git a/pkgs/by-name/in/infra/package.nix b/pkgs/by-name/in/infra/package.nix
index 9929717b539c..acbbe96a6902 100644
--- a/pkgs/by-name/in/infra/package.nix
+++ b/pkgs/by-name/in/infra/package.nix
@@ -29,7 +29,6 @@ buildGoModule rec {
     homepage = "https://github.com/infrahq/infra";
     changelog = "https://github.com/infrahq/infra/raw/v${version}/CHANGELOG.md";
     license = lib.licenses.elastic20;
-    maintainers = with lib.maintainers; [ peterromfeldhk ];
     mainProgram = "infra";
   };
 }
diff --git a/pkgs/by-name/ja/jazzy/package.nix b/pkgs/by-name/ja/jazzy/package.nix
index ef04d10d5c4a..ca9c0ec55d4d 100644
--- a/pkgs/by-name/ja/jazzy/package.nix
+++ b/pkgs/by-name/ja/jazzy/package.nix
@@ -17,7 +17,6 @@ bundlerApp {
     license = licenses.mit;
     platforms = platforms.darwin;
     maintainers = with maintainers; [
-      peterromfeldhk
       nicknovitski
     ];
   };
diff --git a/pkgs/by-name/ku/kubent/package.nix b/pkgs/by-name/ku/kubent/package.nix
index c49a00940220..cb2461379402 100644
--- a/pkgs/by-name/ku/kubent/package.nix
+++ b/pkgs/by-name/ku/kubent/package.nix
@@ -39,6 +39,5 @@ buildGoModule rec {
     homepage = "https://github.com/doitintl/kube-no-trouble";
     license = lib.licenses.mit;
     mainProgram = "kubent";
-    maintainers = with lib.maintainers; [ peterromfeldhk ];
   };
 }
diff --git a/pkgs/by-name/pl/pluto/package.nix b/pkgs/by-name/pl/pluto/package.nix
index 5874718b28b7..7cbbd5c329f6 100644
--- a/pkgs/by-name/pl/pluto/package.nix
+++ b/pkgs/by-name/pl/pluto/package.nix
@@ -31,7 +31,6 @@ buildGoModule rec {
     mainProgram = "pluto";
     license = licenses.asl20;
     maintainers = with maintainers; [
-      peterromfeldhk
       kashw2
     ];
   };
diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
index b9a0f9e4ef04..1f400aa4e543 100644
--- a/pkgs/by-name/so/sonar-scanner-cli/package.nix
+++ b/pkgs/by-name/so/sonar-scanner-cli/package.nix
@@ -76,6 +76,5 @@ maven.buildMavenPackage rec {
     license = lib.licenses.lgpl3Only;
     mainProgram = "sonar-scanner";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ peterromfeldhk ];
   };
 }
diff --git a/pkgs/by-name/tf/tfsec/package.nix b/pkgs/by-name/tf/tfsec/package.nix
index d4bd6c1441de..112cda3154c9 100644
--- a/pkgs/by-name/tf/tfsec/package.nix
+++ b/pkgs/by-name/tf/tfsec/package.nix
@@ -38,7 +38,6 @@ buildGoModule rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       fab
-      peterromfeldhk
     ];
   };
 }
diff --git a/pkgs/by-name/vc/vcluster/package.nix b/pkgs/by-name/vc/vcluster/package.nix
index db82d1b6f456..82d23f812f49 100644
--- a/pkgs/by-name/vc/vcluster/package.nix
+++ b/pkgs/by-name/vc/vcluster/package.nix
@@ -56,7 +56,6 @@ buildGoModule rec {
     license = lib.licenses.asl20;
     mainProgram = "vcluster";
     maintainers = with lib.maintainers; [
-      peterromfeldhk
       qjoly
     ];
   };
diff --git a/pkgs/development/python-modules/azure-containerregistry/default.nix b/pkgs/development/python-modules/azure-containerregistry/default.nix
index 37d7173441ac..2c3e483c99b6 100644
--- a/pkgs/development/python-modules/azure-containerregistry/default.nix
+++ b/pkgs/development/python-modules/azure-containerregistry/default.nix
@@ -42,6 +42,5 @@ buildPythonPackage rec {
     description = "Microsoft Azure Container Registry client library for Python";
     homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/containerregistry/azure-containerregistry";
     license = licenses.mit;
-    maintainers = with maintainers; [ peterromfeldhk ];
   };
 }
diff --git a/pkgs/development/python-modules/django-webpack-loader/default.nix b/pkgs/development/python-modules/django-webpack-loader/default.nix
index 201c5546a2aa..7e60dc34252e 100644
--- a/pkgs/development/python-modules/django-webpack-loader/default.nix
+++ b/pkgs/development/python-modules/django-webpack-loader/default.nix
@@ -31,6 +31,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/owais/django-webpack-loader";
     changelog = "https://github.com/django-webpack/django-webpack-loader/blob/${version}/CHANGELOG.md";
     license = with licenses; [ mit ];
-    maintainers = with maintainers; [ peterromfeldhk ];
   };
 }
diff --git a/pkgs/development/python-modules/minio/default.nix b/pkgs/development/python-modules/minio/default.nix
index 4f84eaea2641..1dfa66daed9d 100644
--- a/pkgs/development/python-modules/minio/default.nix
+++ b/pkgs/development/python-modules/minio/default.nix
@@ -63,7 +63,6 @@ buildPythonPackage rec {
     description = "Simple APIs to access any Amazon S3 compatible object storage server";
     homepage = "https://github.com/minio/minio-py";
     changelog = "https://github.com/minio/minio-py/releases/tag/${src.tag}";
-    maintainers = with maintainers; [ peterromfeldhk ];
     license = licenses.asl20;
   };
 }
diff --git a/pkgs/development/python-modules/pysigma-backend-loki/default.nix b/pkgs/development/python-modules/pysigma-backend-loki/default.nix
index 1ebd91d9c197..058fad6c4941 100644
--- a/pkgs/development/python-modules/pysigma-backend-loki/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-loki/default.nix
@@ -38,6 +38,5 @@ buildPythonPackage rec {
     description = "Library to support the loki backend for pySigma";
     homepage = "https://github.com/grafana/pySigma-backend-loki";
     license = with licenses; [ lgpl21Only ];
-    maintainers = with maintainers; [ peterromfeldhk ];
   };
 }
diff --git a/pkgs/development/python-modules/python-logstash/default.nix b/pkgs/development/python-modules/python-logstash/default.nix
index 71fddc53da0a..3976e1996a2c 100644
--- a/pkgs/development/python-modules/python-logstash/default.nix
+++ b/pkgs/development/python-modules/python-logstash/default.nix
@@ -20,7 +20,6 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python logging handler for Logstash";
     homepage = "https://github.com/vklochan/python-logstash";
-    maintainers = with maintainers; [ peterromfeldhk ];
     license = licenses.mit;
   };
 }
diff --git a/pkgs/development/python-modules/yubico-client/default.nix b/pkgs/development/python-modules/yubico-client/default.nix
index c32239120ba7..13604180ae22 100644
--- a/pkgs/development/python-modules/yubico-client/default.nix
+++ b/pkgs/development/python-modules/yubico-client/default.nix
@@ -23,7 +23,6 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Verifying Yubico OTPs based on the validation protocol version 2.0";
     homepage = "https://github.com/Kami/python-yubico-client/";
-    maintainers = with maintainers; [ peterromfeldhk ];
     license = licenses.bsd3;
   };
 }
diff --git a/pkgs/tools/admin/pulumi-bin/default.nix b/pkgs/tools/admin/pulumi-bin/default.nix
index 2e5376442c88..05932f950772 100644
--- a/pkgs/tools/admin/pulumi-bin/default.nix
+++ b/pkgs/tools/admin/pulumi-bin/default.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation {
     platforms = builtins.attrNames data.pulumiPkgs;
     maintainers = with maintainers; [
       ghuntley
-      peterromfeldhk
       jlesquembre
       cpcloud
       wrbbz
