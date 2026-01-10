From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: drop disassembler
Date: Sat, 10 Jan 2026 21:17:51 +0000
Message-ID: <478823.patch.64c2a338d154@nixpkgs.nixlore.dev>
In-Reply-To: <478823@nixpkgs.nixlore.dev>
References: <478823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478823/commits/64c2a338d1547cb5865d5b2beaef777bb8c36a92
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2022, except for a single approval in 2024. Dropping
according to maintainer guidelines.
---
 maintainers/maintainer-list.nix                            | 6 ------
 maintainers/team-list.nix                                  | 1 -
 pkgs/by-name/ad/adms/package.nix                           | 1 -
 pkgs/by-name/ai/airsonic/package.nix                       | 1 -
 pkgs/by-name/gr/grafana-reporter/package.nix               | 1 -
 pkgs/by-name/ik/iksemel/package.nix                        | 1 -
 pkgs/by-name/li/lifelines/package.nix                      | 1 -
 pkgs/by-name/ma/mailhog/package.nix                        | 1 -
 pkgs/by-name/pd/pdns/package.nix                           | 1 -
 pkgs/by-name/pr/prometheus-surfboard-exporter/package.nix  | 1 -
 pkgs/development/python-modules/cccolutils/default.nix     | 1 -
 pkgs/development/python-modules/openidc-client/default.nix | 1 -
 pkgs/development/python-modules/rpmfluff/default.nix       | 1 -
 13 files changed, 18 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 273ef1dd7cfb..fc085d9f04b8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6737,12 +6737,6 @@
     githubId = 392583;
     name = "Dirk-Willem van Gulik";
   };
-  disassembler = {
-    email = "disasm@gmail.com";
-    github = "disassembler";
-    githubId = 651205;
-    name = "Samuel Leathers";
-  };
   disserman = {
     email = "disserman@gmail.com";
     github = "divi255";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index c1c1f1b4b39f..77beb26f3339 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -502,7 +502,6 @@ with lib.maintainers;
   iog = {
     members = [
       cleverca22
-      disassembler
     ];
     scope = "Input-Output Global employees, which maintain critical software";
     shortName = "Input-Output Global employees";
diff --git a/pkgs/by-name/ad/adms/package.nix b/pkgs/by-name/ad/adms/package.nix
index 5119f16e97a8..405c1f510d82 100644
--- a/pkgs/by-name/ad/adms/package.nix
+++ b/pkgs/by-name/ad/adms/package.nix
@@ -49,7 +49,6 @@ stdenv.mkDerivation rec {
     description = "Automatic device model synthesizer";
     homepage = "https://github.com/Qucs/adms";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ disassembler ];
     platforms = with lib.platforms; unix;
   };
 }
diff --git a/pkgs/by-name/ai/airsonic/package.nix b/pkgs/by-name/ai/airsonic/package.nix
index 1fc5177be36d..d34667a32f9c 100644
--- a/pkgs/by-name/ai/airsonic/package.nix
+++ b/pkgs/by-name/ai/airsonic/package.nix
@@ -29,6 +29,5 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.gpl3;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ disassembler ];
   };
 }
diff --git a/pkgs/by-name/gr/grafana-reporter/package.nix b/pkgs/by-name/gr/grafana-reporter/package.nix
index 04a740d1bddb..25e16107600c 100644
--- a/pkgs/by-name/gr/grafana-reporter/package.nix
+++ b/pkgs/by-name/gr/grafana-reporter/package.nix
@@ -39,6 +39,5 @@ buildGoModule rec {
     mainProgram = "grafana-reporter";
     homepage = "https://github.com/IzakMarais/reporter";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.disassembler ];
   };
 }
diff --git a/pkgs/by-name/ik/iksemel/package.nix b/pkgs/by-name/ik/iksemel/package.nix
index fe124d3f729d..3fc9bf9e1794 100644
--- a/pkgs/by-name/ik/iksemel/package.nix
+++ b/pkgs/by-name/ik/iksemel/package.nix
@@ -37,7 +37,6 @@ stdenv.mkDerivation rec {
 
     homepage = "https://github.com/timothytylee/iksemel-1.4";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ disassembler ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/li/lifelines/package.nix b/pkgs/by-name/li/lifelines/package.nix
index 4f45e30442c3..8d123c865b2a 100644
--- a/pkgs/by-name/li/lifelines/package.nix
+++ b/pkgs/by-name/li/lifelines/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation {
     description = "Genealogy tool with ncurses interface";
     homepage = "https://lifelines.github.io/lifelines/";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.disassembler ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ma/mailhog/package.nix b/pkgs/by-name/ma/mailhog/package.nix
index ddfc7a54753d..bac7fee18371 100644
--- a/pkgs/by-name/ma/mailhog/package.nix
+++ b/pkgs/by-name/ma/mailhog/package.nix
@@ -40,7 +40,6 @@ buildGoModule rec {
     homepage = "https://github.com/mailhog/MailHog";
     changelog = "https://github.com/mailhog/MailHog/releases/tag/v${version}";
     maintainers = with lib.maintainers; [
-      disassembler
       jojosch
     ];
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/pd/pdns/package.nix b/pkgs/by-name/pd/pdns/package.nix
index 9a0ea3f37d70..e691e76e963b 100644
--- a/pkgs/by-name/pd/pdns/package.nix
+++ b/pkgs/by-name/pd/pdns/package.nix
@@ -108,7 +108,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       mic92
-      disassembler
       nickcao
     ];
   };
diff --git a/pkgs/by-name/pr/prometheus-surfboard-exporter/package.nix b/pkgs/by-name/pr/prometheus-surfboard-exporter/package.nix
index d2bf5f120bc3..aa990aa2b125 100644
--- a/pkgs/by-name/pr/prometheus-surfboard-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-surfboard-exporter/package.nix
@@ -29,7 +29,6 @@ buildGoModule rec {
     mainProgram = "surfboard_exporter";
     homepage = "https://github.com/ipstatic/surfboard_exporter";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ disassembler ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/cccolutils/default.nix b/pkgs/development/python-modules/cccolutils/default.nix
index ff973885feb4..78b1b3d468e3 100644
--- a/pkgs/development/python-modules/cccolutils/default.nix
+++ b/pkgs/development/python-modules/cccolutils/default.nix
@@ -39,6 +39,5 @@ buildPythonPackage rec {
     description = "Python Kerberos 5 Credential Cache Collection Utilities";
     homepage = "https://pagure.io/cccolutils";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ disassembler ];
   };
 }
diff --git a/pkgs/development/python-modules/openidc-client/default.nix b/pkgs/development/python-modules/openidc-client/default.nix
index ee7b57a9c807..b5d05ab5b894 100644
--- a/pkgs/development/python-modules/openidc-client/default.nix
+++ b/pkgs/development/python-modules/openidc-client/default.nix
@@ -22,6 +22,5 @@ buildPythonPackage rec {
     description = "CLI python OpenID Connect client with token caching and management";
     homepage = "https://github.com/puiterwijk";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ disassembler ];
   };
 }
diff --git a/pkgs/development/python-modules/rpmfluff/default.nix b/pkgs/development/python-modules/rpmfluff/default.nix
index 8c5f88e89df1..920b153b5577 100644
--- a/pkgs/development/python-modules/rpmfluff/default.nix
+++ b/pkgs/development/python-modules/rpmfluff/default.nix
@@ -22,6 +22,5 @@ buildPythonPackage rec {
     description = "Lightweight way of building RPMs, and sabotaging them";
     homepage = "https://pagure.io/rpmfluff";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ disassembler ];
   };
 }
