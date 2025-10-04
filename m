From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop pradeepchhetri
Date: Sat, 04 Oct 2025 23:44:05 +0000
Message-ID: <448682.patch.575d53279cb3@nixpkgs.nixlore.dev>
In-Reply-To: <448682@nixpkgs.nixlore.dev>
References: <448682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448682/commits/575d53279cb3172dce9d0a4ed9f57b87537ea770
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2017, not a member of the NixOS org, can't be pinged for
review.

(cherry picked from commit bd54791411dad5962e3a72c85aff9806bc206f16)
---
 maintainers/maintainer-list.nix                        | 6 ------
 pkgs/applications/networking/cluster/nomad/default.nix | 1 -
 pkgs/by-name/co/consul-template/package.nix            | 1 -
 pkgs/by-name/co/consul/package.nix                     | 1 -
 pkgs/by-name/en/envconsul/package.nix                  | 1 -
 pkgs/by-name/ht/httplab/package.nix                    | 1 -
 pkgs/by-name/ri/riemann_c_client/package.nix           | 1 -
 pkgs/by-name/se/serfdom/package.nix                    | 1 -
 pkgs/by-name/va/vault/package.nix                      | 1 -
 pkgs/by-name/wu/wuzz/package.nix                       | 1 -
 pkgs/by-name/zo/zookeeper/package.nix                  | 1 -
 pkgs/tools/networking/openconnect/common.nix           | 1 -
 12 files changed, 17 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a89f9d057ed0..74e1cac7a5a0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19840,12 +19840,6 @@
     github = "ppom0";
     githubId = 38916722;
   };
-  pradeepchhetri = {
-    email = "pradeep.chhetri89@gmail.com";
-    github = "pradeepchhetri";
-    githubId = 2232667;
-    name = "Pradeep Chhetri";
-  };
   pradyuman = {
     email = "me@pradyuman.co";
     github = "pradyuman";
diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
index c48a154d39e0..1009364a16d3 100644
--- a/pkgs/applications/networking/cluster/nomad/default.nix
+++ b/pkgs/applications/networking/cluster/nomad/default.nix
@@ -65,7 +65,6 @@ let
           inherit license;
           maintainers = with maintainers; [
             rushmorem
-            pradeepchhetri
             techknowlogick
             cottand
           ];
diff --git a/pkgs/by-name/co/consul-template/package.nix b/pkgs/by-name/co/consul-template/package.nix
index ca14013c21b2..5fe24140b35d 100644
--- a/pkgs/by-name/co/consul-template/package.nix
+++ b/pkgs/by-name/co/consul-template/package.nix
@@ -33,7 +33,6 @@ buildGoModule rec {
     license = licenses.mpl20;
     maintainers = with maintainers; [
       cpcloud
-      pradeepchhetri
     ];
     mainProgram = "consul-template";
   };
diff --git a/pkgs/by-name/co/consul/package.nix b/pkgs/by-name/co/consul/package.nix
index 0f6d71d1005d..82ae8cc50594 100644
--- a/pkgs/by-name/co/consul/package.nix
+++ b/pkgs/by-name/co/consul/package.nix
@@ -58,7 +58,6 @@ buildGoModule rec {
     license = licenses.bsl11;
     maintainers = with maintainers; [
       adamcstephens
-      pradeepchhetri
       vdemeester
       nh2
       techknowlogick
diff --git a/pkgs/by-name/en/envconsul/package.nix b/pkgs/by-name/en/envconsul/package.nix
index a7144c07e7a1..35e06980b15e 100644
--- a/pkgs/by-name/en/envconsul/package.nix
+++ b/pkgs/by-name/en/envconsul/package.nix
@@ -34,7 +34,6 @@ buildGoModule rec {
     homepage = "https://github.com/hashicorp/envconsul/";
     description = "Read and set environmental variables for processes from Consul";
     license = licenses.mpl20;
-    maintainers = with maintainers; [ pradeepchhetri ];
     mainProgram = "envconsul";
   };
 }
diff --git a/pkgs/by-name/ht/httplab/package.nix b/pkgs/by-name/ht/httplab/package.nix
index fd2257ef8f90..3b7034fc9c9a 100644
--- a/pkgs/by-name/ht/httplab/package.nix
+++ b/pkgs/by-name/ht/httplab/package.nix
@@ -26,7 +26,6 @@ buildGoModule rec {
     homepage = "https://github.com/qustavo/httplab";
     description = "Interactive WebServer";
     license = licenses.mit;
-    maintainers = with maintainers; [ pradeepchhetri ];
     mainProgram = "httplab";
   };
 }
diff --git a/pkgs/by-name/ri/riemann_c_client/package.nix b/pkgs/by-name/ri/riemann_c_client/package.nix
index 6c11b99326d3..5a691d0fd29e 100644
--- a/pkgs/by-name/ri/riemann_c_client/package.nix
+++ b/pkgs/by-name/ri/riemann_c_client/package.nix
@@ -57,7 +57,6 @@ stdenv.mkDerivation rec {
     description = "C client library for the Riemann monitoring system";
     mainProgram = "riemann-client";
     license = licenses.eupl12;
-    maintainers = with maintainers; [ pradeepchhetri ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/se/serfdom/package.nix b/pkgs/by-name/se/serfdom/package.nix
index 274e79664648..d587a397362d 100644
--- a/pkgs/by-name/se/serfdom/package.nix
+++ b/pkgs/by-name/se/serfdom/package.nix
@@ -40,6 +40,5 @@ buildGoModule rec {
     '';
     homepage = "https://www.serf.io";
     license = licenses.mpl20;
-    maintainers = with maintainers; [ pradeepchhetri ];
   };
 }
diff --git a/pkgs/by-name/va/vault/package.nix b/pkgs/by-name/va/vault/package.nix
index 3e42b93e788d..22268b216a36 100644
--- a/pkgs/by-name/va/vault/package.nix
+++ b/pkgs/by-name/va/vault/package.nix
@@ -75,7 +75,6 @@ buildGoModule rec {
       rushmorem
       lnl7
       offline
-      pradeepchhetri
       Chili-Man
       techknowlogick
     ];
diff --git a/pkgs/by-name/wu/wuzz/package.nix b/pkgs/by-name/wu/wuzz/package.nix
index d67236051250..bd9edb99968a 100644
--- a/pkgs/by-name/wu/wuzz/package.nix
+++ b/pkgs/by-name/wu/wuzz/package.nix
@@ -31,7 +31,6 @@ buildGoModule rec {
     homepage = "https://github.com/asciimoo/wuzz";
     description = "Interactive cli tool for HTTP inspection";
     license = licenses.agpl3Only;
-    maintainers = with maintainers; [ pradeepchhetri ];
     mainProgram = "wuzz";
   };
 }
diff --git a/pkgs/by-name/zo/zookeeper/package.nix b/pkgs/by-name/zo/zookeeper/package.nix
index 192cba33efcd..6a027289cf4e 100644
--- a/pkgs/by-name/zo/zookeeper/package.nix
+++ b/pkgs/by-name/zo/zookeeper/package.nix
@@ -57,7 +57,6 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       nathan-gs
-      pradeepchhetri
       ztzg
     ];
     platforms = platforms.unix;
diff --git a/pkgs/tools/networking/openconnect/common.nix b/pkgs/tools/networking/openconnect/common.nix
index b46438481254..a3b76f017c17 100644
--- a/pkgs/tools/networking/openconnect/common.nix
+++ b/pkgs/tools/networking/openconnect/common.nix
@@ -60,7 +60,6 @@ stdenv.mkDerivation {
     homepage = "https://www.infradead.org/openconnect/";
     license = licenses.lgpl21Only;
     maintainers = with maintainers; [
-      pradeepchhetri
       tricktron
       pentane
     ];
