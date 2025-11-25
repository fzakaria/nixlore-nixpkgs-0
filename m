From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/29] maintainers: drop fadenb
Date: Tue, 25 Nov 2025 18:48:22 +0000
Message-ID: <465018.patch.461205128307@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/4612051283074e70164702a472fa6af5582fd5d2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly inactive since 2024, does not react to maintainer pings.
---
 maintainers/maintainer-list.nix                          | 6 ------
 maintainers/team-list.nix                                | 1 -
 pkgs/by-name/gr/grepcidr/package.nix                     | 1 -
 pkgs/by-name/gt/gti/package.nix                          | 1 -
 pkgs/by-name/ha/hashcat-utils/package.nix                | 1 -
 pkgs/by-name/nd/ndppd/package.nix                        | 1 -
 pkgs/by-name/nn/nntp-proxy/package.nix                   | 1 -
 pkgs/by-name/so/sonarr/package.nix                       | 1 -
 pkgs/by-name/sy/systemd-journal2gelf/package.nix         | 1 -
 pkgs/by-name/uf/uftp/package.nix                         | 1 -
 pkgs/development/python-modules/phonenumbers/default.nix | 1 -
 pkgs/misc/logging/beats/7.x.nix                          | 1 -
 pkgs/tools/misc/graylog/plugins.nix                      | 1 -
 13 files changed, 18 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8738f5b07f0f..ddd89802b6f9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8322,12 +8322,6 @@
     githubId = 88741530;
     name = "Fabian Rigoll";
   };
-  fadenb = {
-    email = "tristan.helmich+nixos@gmail.com";
-    github = "fadenb";
-    githubId = 878822;
-    name = "Tristan Helmich";
-  };
   famfo = {
     name = "famfo";
     email = "famfo+nixpkgs@famfo.xyz";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 210ffba3ba71..1766ae022e3a 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -640,7 +640,6 @@ with lib.maintainers;
   matrix = {
     members = [
       ma27
-      fadenb
       mguentner
       dandellion
       nickcao
diff --git a/pkgs/by-name/gr/grepcidr/package.nix b/pkgs/by-name/gr/grepcidr/package.nix
index 0d1ec5f64822..d878ee48e5fd 100644
--- a/pkgs/by-name/gr/grepcidr/package.nix
+++ b/pkgs/by-name/gr/grepcidr/package.nix
@@ -20,7 +20,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.pc-tools.net/unix/grepcidr/";
     license = licenses.gpl3;
     platforms = platforms.unix;
-    maintainers = [ maintainers.fadenb ];
     mainProgram = "grepcidr";
   };
 }
diff --git a/pkgs/by-name/gt/gti/package.nix b/pkgs/by-name/gt/gti/package.nix
index faf0dcfc8468..87c279701d20 100644
--- a/pkgs/by-name/gt/gti/package.nix
+++ b/pkgs/by-name/gt/gti/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation rec {
     homepage = "https://r-wos.org/hacks/gti";
     license = licenses.mit;
     description = "Humorous typo-based git runner; drives a car over the terminal";
-    maintainers = with maintainers; [ fadenb ];
     platforms = platforms.unix;
     mainProgram = "gti";
   };
diff --git a/pkgs/by-name/ha/hashcat-utils/package.nix b/pkgs/by-name/ha/hashcat-utils/package.nix
index dc717c51b7b3..631cc1fa5092 100644
--- a/pkgs/by-name/ha/hashcat-utils/package.nix
+++ b/pkgs/by-name/ha/hashcat-utils/package.nix
@@ -29,6 +29,5 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/hashcat/hashcat-utils";
     license = licenses.mit;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ fadenb ];
   };
 }
diff --git a/pkgs/by-name/nd/ndppd/package.nix b/pkgs/by-name/nd/ndppd/package.nix
index bb0fda862e98..8f71e1d733a7 100644
--- a/pkgs/by-name/nd/ndppd/package.nix
+++ b/pkgs/by-name/nd/ndppd/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/DanielAdolfsson/ndppd";
     license = licenses.gpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ fadenb ];
     mainProgram = "ndppd";
   };
 }
diff --git a/pkgs/by-name/nn/nntp-proxy/package.nix b/pkgs/by-name/nn/nntp-proxy/package.nix
index 48c5bc78edf1..d0c00553466a 100644
--- a/pkgs/by-name/nn/nntp-proxy/package.nix
+++ b/pkgs/by-name/nn/nntp-proxy/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation {
     description = "Simple NNTP proxy with SSL support";
     homepage = "https://github.com/nieluj/nntp-proxy";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.fadenb ];
     platforms = lib.platforms.all;
     mainProgram = "nntp-proxy";
   };
diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index 3db36aa85bbd..a9b51634a9b9 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -200,7 +200,6 @@ buildDotnetModule {
     homepage = "https://sonarr.tv";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      fadenb
       purcell
       tie
       niklaskorz
diff --git a/pkgs/by-name/sy/systemd-journal2gelf/package.nix b/pkgs/by-name/sy/systemd-journal2gelf/package.nix
index 65ffe95cdf00..da4d9c8bbf42 100644
--- a/pkgs/by-name/sy/systemd-journal2gelf/package.nix
+++ b/pkgs/by-name/sy/systemd-journal2gelf/package.nix
@@ -29,7 +29,6 @@ buildGoModule {
     homepage = "https://github.com/parse-nl/SystemdJournal2Gelf";
     license = licenses.bsd2;
     maintainers = with maintainers; [
-      fadenb
       fpletz
     ];
     mainProgram = "SystemdJournal2Gelf";
diff --git a/pkgs/by-name/uf/uftp/package.nix b/pkgs/by-name/uf/uftp/package.nix
index 831493a3c622..f3298fcd7f5f 100644
--- a/pkgs/by-name/uf/uftp/package.nix
+++ b/pkgs/by-name/uf/uftp/package.nix
@@ -35,7 +35,6 @@ stdenv.mkDerivation rec {
     description = "Encrypted UDP based FTP with multicast";
     homepage = "https://uftp-multicast.sourceforge.net/";
     license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.fadenb ];
     platforms = with lib.platforms; linux ++ darwin;
   };
 }
diff --git a/pkgs/development/python-modules/phonenumbers/default.nix b/pkgs/development/python-modules/phonenumbers/default.nix
index ce2ab2e57b44..1cb96a27a078 100644
--- a/pkgs/development/python-modules/phonenumbers/default.nix
+++ b/pkgs/development/python-modules/phonenumbers/default.nix
@@ -32,6 +32,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/daviddrysdale/python-phonenumbers";
     changelog = "https://github.com/daviddrysdale/python-phonenumbers/blob/v${version}/python/HISTORY.md";
     license = licenses.asl20;
-    maintainers = with maintainers; [ fadenb ];
   };
 }
diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
index 13c7ce8e3979..8f5b8d607c3a 100644
--- a/pkgs/misc/logging/beats/7.x.nix
+++ b/pkgs/misc/logging/beats/7.x.nix
@@ -32,7 +32,6 @@ let
           homepage = "https://www.elastic.co/products/beats";
           license = licenses.asl20;
           maintainers = with maintainers; [
-            fadenb
             basvandijk
             dfithian
           ];
diff --git a/pkgs/tools/misc/graylog/plugins.nix b/pkgs/tools/misc/graylog/plugins.nix
index 4f5e5d1e7bc0..95b0c09039e6 100644
--- a/pkgs/tools/misc/graylog/plugins.nix
+++ b/pkgs/tools/misc/graylog/plugins.nix
@@ -32,7 +32,6 @@ let
         nativeBuildInputs = [ unzip ];
         meta = a.meta // {
           platforms = graylogPackage.meta.platforms;
-          maintainers = (a.meta.maintainers or [ ]) ++ [ maintainers.fadenb ];
           sourceProvenance = with sourceTypes; [ binaryBytecode ];
         };
       }
