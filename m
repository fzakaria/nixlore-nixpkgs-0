From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: switch to hash = "sha256-*" SRI format
Date: Tue, 09 Sep 2025 21:00:29 +0000
Message-ID: <441586.patch.06efb8b26a9a@nixpkgs.nixlore.dev>
In-Reply-To: <441586@nixpkgs.nixlore.dev>
References: <441586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441586/commits/06efb8b26a9a5786ba4ec8aae904c2dc151ad67f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  -  migrate hashes to SRI format
  -  switch to archived alure download link, broken upstream
  -  switch to archived penguin.cz, broken upstream
  -  antiword: archive download url
---
 .../audio/bitwig-studio/bitwig-studio3.nix    |  2 +-
 .../audio/bitwig-studio/bitwig-studio4.nix    |  2 +-
 pkgs/applications/audio/chuck/default.nix     |  2 +-
 .../audio/codecserver/default.nix             |  2 +-
 pkgs/by-name/_2/_2048-in-terminal/package.nix |  2 +-
 pkgs/by-name/_2/_20kly/package.nix            |  2 +-
 pkgs/by-name/_3/_3270font/package.nix         |  2 +-
 pkgs/by-name/_3/_3mux/package.nix             |  2 +-
 pkgs/by-name/_3/_3proxy/package.nix           |  2 +-
 pkgs/by-name/_6/_6tunnel/package.nix          |  2 +-
 pkgs/by-name/_9/_915resolution/package.nix    |  2 +-
 pkgs/by-name/_9/_9menu/package.nix            |  2 +-
 pkgs/by-name/_9/_9pfs/package.nix             |  2 +-
 pkgs/by-name/aa/aaa/package.nix               |  2 +-
 pkgs/by-name/aa/aalib/package.nix             |  2 +-
 pkgs/by-name/ab/abbaye-des-morts/package.nix  |  2 +-
 .../ab/abi-compliance-checker/package.nix     |  2 +-
 pkgs/by-name/ab/abi-dumper/package.nix        |  2 +-
 pkgs/by-name/ab/abootimg/package.nix          |  2 +-
 pkgs/by-name/ac/accountsservice/package.nix   |  2 +-
 pkgs/by-name/ac/acct/package.nix              |  2 +-
 .../ac/accuraterip-checksum/package.nix       |  2 +-
 pkgs/by-name/ac/ace/package.nix               |  2 +-
 pkgs/by-name/ac/acme/package.nix              |  2 +-
 pkgs/by-name/ac/acpi/package.nix              |  2 +-
 pkgs/by-name/ac/acpid/package.nix             |  2 +-
 pkgs/by-name/ac/acpilight/package.nix         |  2 +-
 pkgs/by-name/ac/acpitool/package.nix          | 16 +++++-----
 pkgs/by-name/ac/acsccid/package.nix           |  2 +-
 pkgs/by-name/ac/actkbd/package.nix            |  2 +-
 pkgs/by-name/ad/adafruit-ampy/package.nix     |  2 +-
 pkgs/by-name/ad/adaptivecpp/package.nix       |  2 +-
 pkgs/by-name/ad/adbfs-rootless/package.nix    |  2 +-
 pkgs/by-name/ad/addlicense/package.nix        |  2 +-
 pkgs/by-name/ad/adementary-theme/package.nix  |  2 +-
 pkgs/by-name/ad/adreaper/package.nix          |  2 +-
 pkgs/by-name/ad/adriconf/package.nix          |  2 +-
 pkgs/by-name/ae/aeolus/package.nix            |  2 +-
 pkgs/by-name/ae/aerospace/package.nix         |  2 +-
 pkgs/by-name/ae/aescrypt/package.nix          |  2 +-
 pkgs/by-name/ae/aesfix/package.nix            |  2 +-
 pkgs/by-name/ae/aeskeyfind/package.nix        |  2 +-
 pkgs/by-name/ae/aespipe/package.nix           |  2 +-
 pkgs/by-name/ae/aewan/package.nix             |  8 ++---
 pkgs/by-name/af/afetch/package.nix            |  2 +-
 pkgs/by-name/af/afew/package.nix              |  2 +-
 pkgs/by-name/af/afflib/package.nix            |  2 +-
 pkgs/by-name/af/afio/package.nix              |  2 +-
 pkgs/by-name/af/afterburn/package.nix         |  2 +-
 pkgs/by-name/af/afuse/package.nix             |  2 +-
 pkgs/by-name/ag/agave/package.nix             |  2 +-
 pkgs/by-name/ag/agdsn-zsh-config/package.nix  |  2 +-
 pkgs/by-name/ag/agenix-cli/package.nix        |  2 +-
 pkgs/by-name/ag/agi/package.nix               |  2 +-
 .../by-name/ag/agkozak-zsh-prompt/package.nix |  2 +-
 pkgs/by-name/ag/agorakit/package.nix          |  2 +-
 pkgs/by-name/ah/aha/package.nix               |  2 +-
 pkgs/by-name/ah/ahk_x11/shards.nix            | 24 +++++++--------
 pkgs/by-name/ai/airwindows-lv2/package.nix    |  2 +-
 pkgs/by-name/ak/akira-unstable/package.nix    |  2 +-
 pkgs/by-name/al/alan/package.nix              |  2 +-
 pkgs/by-name/al/albatross/package.nix         |  2 +-
 pkgs/by-name/al/alchemy/package.nix           |  2 +-
 pkgs/by-name/al/aldo/package.nix              |  2 +-
 pkgs/by-name/al/alegreya-sans/package.nix     |  2 +-
 .../al/alertmanager-irc-relay/package.nix     |  2 +-
 pkgs/by-name/al/alglib/package.nix            |  2 +-
 pkgs/by-name/al/align/package.nix             |  2 +-
 pkgs/by-name/al/almanah/package.nix           |  2 +-
 pkgs/by-name/al/altair/package.nix            |  2 +-
 pkgs/by-name/al/alttab/package.nix            |  2 +-
 pkgs/by-name/al/alure/package.nix             |  4 +--
 .../amazon-ecr-credential-helper/package.nix  |  2 +-
 pkgs/by-name/am/amazon-ecs-cli/package.nix    |  4 +--
 pkgs/by-name/am/amber-theme/package.nix       |  2 +-
 pkgs/by-name/am/amber/package.nix             |  2 +-
 pkgs/by-name/am/ameba-ls/shards.nix           | 10 +++----
 pkgs/by-name/am/amf-headers/package.nix       |  2 +-
 pkgs/by-name/am/amidst/package.nix            |  2 +-
 pkgs/by-name/am/aml/package.nix               |  2 +-
 pkgs/by-name/am/among-sus/package.nix         |  2 +-
 pkgs/by-name/am/amqpcat/shards.nix            |  4 +--
 pkgs/by-name/am/amrnb/package.nix             |  6 ++--
 pkgs/by-name/am/ams-lv2/package.nix           |  2 +-
 pkgs/by-name/an/analog/package.nix            |  2 +-
 pkgs/by-name/an/ananicy/package.nix           |  4 +--
 pkgs/by-name/an/anarchism/package.nix         |  2 +-
 pkgs/by-name/an/anders/package.nix            |  2 +-
 .../an/android-file-transfer/package.nix      |  2 +-
 pkgs/by-name/an/angelscript/package.nix       |  2 +-
 pkgs/by-name/an/angle-grinder/package.nix     |  2 +-
 pkgs/by-name/an/angsd/package.nix             |  2 +-
 pkgs/by-name/an/anime-downloader/package.nix  |  2 +-
 pkgs/by-name/an/antiword/package.nix          |  4 +--
 pkgs/by-name/an/anttweakbar/package.nix       |  2 +-
 .../ap/apache-directory-server/package.nix    |  2 +-
 pkgs/by-name/ap/apfelgrid/package.nix         |  2 +-
 pkgs/by-name/ap/apg/package.nix               |  2 +-
 pkgs/by-name/ap/apksigcopier/package.nix      |  2 +-
 pkgs/by-name/ap/app2unit/package.nix          |  2 +-
 pkgs/by-name/ap/appeditor/package.nix         |  2 +-
 pkgs/by-name/ap/appgate-sdp/package.nix       |  2 +-
 .../by-name/ap/appindicator-sharp/package.nix |  2 +-
 pkgs/by-name/ap/appstream-glib/package.nix    |  2 +-
 pkgs/by-name/ap/appvm/package.nix             |  2 +-
 pkgs/by-name/ap/aprutil/package.nix           |  2 +-
 pkgs/by-name/ar/arc-kde-theme/package.nix     |  2 +-
 pkgs/by-name/ar/arc-theme/package.nix         |  2 +-
 pkgs/by-name/ar/archivy/package.nix           |  2 +-
 pkgs/by-name/ar/arduino-ci/package.nix        |  2 +-
 pkgs/by-name/ar/arduino-mk/package.nix        |  2 +-
 pkgs/by-name/ar/argo-rollouts/package.nix     |  2 +-
 pkgs/by-name/ar/argocd-autopilot/package.nix  |  2 +-
 pkgs/by-name/ar/argparse/package.nix          |  2 +-
 pkgs/by-name/ar/argus-clients/package.nix     |  2 +-
 pkgs/by-name/ar/aria2/package.nix             |  2 +-
 pkgs/by-name/ar/aribb25/package.nix           |  6 ++--
 pkgs/by-name/ar/armips/package.nix            |  2 +-
 pkgs/by-name/ar/arp-scan/package.nix          |  2 +-
 pkgs/by-name/ar/arpack/package.nix            |  2 +-
 pkgs/by-name/ar/arpoison/package.nix          |  2 +-
 pkgs/by-name/ar/arsenal/package.nix           |  2 +-
 pkgs/by-name/at/atanks/package.nix            |  2 +-
 pkgs/by-name/at/atlassian-cli/package.nix     |  2 +-
 pkgs/by-name/at/atomicparsley/package.nix     |  2 +-
 pkgs/by-name/at/ats-acc/package.nix           |  2 +-
 pkgs/by-name/au/audiofile/package.nix         | 30 +++++++++----------
 pkgs/by-name/au/audiothekar/package.nix       |  2 +-
 pkgs/by-name/au/audiowaveform/package.nix     |  2 +-
 pkgs/by-name/au/augustus/package.nix          |  2 +-
 pkgs/by-name/au/autofs5/package.nix           |  2 +-
 pkgs/by-name/au/automirror/package.nix        |  2 +-
 pkgs/by-name/au/autopanosiftc/package.nix     |  4 +--
 pkgs/by-name/au/autorestic/package.nix        |  2 +-
 pkgs/by-name/au/autorevision/package.nix      |  2 +-
 pkgs/by-name/au/autossh/package.nix           |  2 +-
 pkgs/by-name/au/autotalent/package.nix        |  2 +-
 pkgs/by-name/av/aviator/package.nix           |  2 +-
 pkgs/by-name/av/avidemux/package.nix          |  2 +-
 pkgs/by-name/av/avizo/package.nix             |  2 +-
 pkgs/by-name/av/avocode/package.nix           |  2 +-
 pkgs/by-name/av/avrdude/package.nix           |  2 +-
 pkgs/by-name/av/avro-c/package.nix            |  2 +-
 pkgs/by-name/av/avro-tools/package.nix        |  2 +-
 pkgs/by-name/aw/aws-assume-role/package.nix   |  2 +-
 pkgs/by-name/aw/aws-c-compression/package.nix |  2 +-
 pkgs/by-name/aw/aws-checksums/package.nix     |  2 +-
 pkgs/by-name/aw/aws-crt-cpp/package.nix       |  2 +-
 pkgs/by-name/aw/aws-lambda-rie/package.nix    |  2 +-
 pkgs/by-name/aw/aws-rotate-key/package.nix    |  2 +-
 pkgs/by-name/aw/aws-sso-creds/package.nix     |  2 +-
 pkgs/by-name/aw/awslogs/package.nix           |  2 +-
 pkgs/by-name/aw/awsls/package.nix             |  2 +-
 pkgs/by-name/aw/awsrm/package.nix             |  2 +-
 pkgs/by-name/aw/awstats/package.nix           |  2 +-
 pkgs/by-name/aw/awsweeper/package.nix         |  2 +-
 pkgs/by-name/ay/ayatana-ido/package.nix       |  2 +-
 pkgs/by-name/ih/ihp-new/package.nix           |  2 +-
 pkgs/by-name/sn/snabb/package.nix             |  2 +-
 pkgs/by-name/sn/snapper/package.nix           |  2 +-
 pkgs/by-name/sn/snappymail/package.nix        |  2 +-
 pkgs/by-name/sn/snarkos/package.nix           |  2 +-
 pkgs/by-name/sn/snet/package.nix              |  2 +-
 pkgs/by-name/sn/sngrep/package.nix            |  2 +-
 pkgs/by-name/sn/snipes/package.nix            |  4 +--
 pkgs/by-name/sn/sniproxy/package.nix          |  2 +-
 pkgs/by-name/sn/snixembed/package.nix         |  2 +-
 pkgs/by-name/sn/snmpcheck/package.nix         |  2 +-
 pkgs/by-name/sn/snooze/package.nix            |  2 +-
 pkgs/by-name/sn/snowcat/package.nix           |  2 +-
 pkgs/by-name/sn/snowflake/package.nix         |  2 +-
 pkgs/by-name/sn/snowsql/package.nix           |  2 +-
 172 files changed, 222 insertions(+), 222 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
index 7c6c91615465..dfc378e8b9b3 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://downloads.bitwig.com/stable/${version}/${pname}-${version}.deb";
-    sha256 = "sha256-cF8gVPjM0KUcKOW09uFccp4/lzbUmZcBkVOwr/A/8Yw=";
+    hash = "sha256-cF8gVPjM0KUcKOW09uFccp4/lzbUmZcBkVOwr/A/8Yw=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
index fcfcd3b09b11..d92aa6edb060 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://downloads.bitwig.com/stable/${version}/${pname}-${version}.deb";
-    sha256 = "sha256-gtQ1mhXk0AqGidZk5TCzSR58pD1JJoELMBmELtqyb4U=";
+    hash = "sha256-gtQ1mhXk0AqGidZk5TCzSR58pD1JJoELMBmELtqyb4U=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/audio/chuck/default.nix b/pkgs/applications/audio/chuck/default.nix
index 0c9f2f1932f1..dec34d7ca51c 100644
--- a/pkgs/applications/audio/chuck/default.nix
+++ b/pkgs/applications/audio/chuck/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://chuck.cs.princeton.edu/release/files/chuck-${version}.tgz";
-    sha256 = "sha256-hIwsC9rYgXWSTFqUufKGqoT0Gnsf4nR4KQ0iSVbj8xg=";
+    hash = "sha256-hIwsC9rYgXWSTFqUufKGqoT0Gnsf4nR4KQ0iSVbj8xg=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/audio/codecserver/default.nix b/pkgs/applications/audio/codecserver/default.nix
index 231e9619a33a..596ae689ad06 100644
--- a/pkgs/applications/audio/codecserver/default.nix
+++ b/pkgs/applications/audio/codecserver/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "jketterl";
     repo = pname;
     rev = version;
-    sha256 = "sha256-JzaVBFl3JsFNDm4gy1qOKA9uAjUjNeMiI39l5gfH0aE=";
+    hash = "sha256-JzaVBFl3JsFNDm4gy1qOKA9uAjUjNeMiI39l5gfH0aE=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/_2/_2048-in-terminal/package.nix b/pkgs/by-name/_2/_2048-in-terminal/package.nix
index 3ebc6259edbb..23834680c6d9 100644
--- a/pkgs/by-name/_2/_2048-in-terminal/package.nix
+++ b/pkgs/by-name/_2/_2048-in-terminal/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     owner = "alewmoose";
     repo = "2048-in-terminal";
     rev = "bf22f868a2e0e572f22153468585ec0226a4b8b2";
-    sha256 = "sha256-Y5ZQYWOiG3QZZsr+d7olUDGAQ1LhRG9X2hBNQDx+Ztw=";
+    hash = "sha256-Y5ZQYWOiG3QZZsr+d7olUDGAQ1LhRG9X2hBNQDx+Ztw=";
   };
 
   buildInputs = [ ncurses ];
diff --git a/pkgs/by-name/_2/_20kly/package.nix b/pkgs/by-name/_2/_20kly/package.nix
index ed0c204fc799..392d96b55c48 100644
--- a/pkgs/by-name/_2/_20kly/package.nix
+++ b/pkgs/by-name/_2/_20kly/package.nix
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication rec {
     owner = "20kly";
     repo = "20kly";
     tag = "v${version}";
-    sha256 = "1zxsxg49a02k7zidx3kgk2maa0vv0n1f9wrl5vch07sq3ghvpphx";
+    hash = "sha256-Hd674RtYHwDZLjTz5IIFewOlqphvjt7iP1MAlcjruv8=";
   };
 
   patchPhase = ''
diff --git a/pkgs/by-name/_3/_3270font/package.nix b/pkgs/by-name/_3/_3270font/package.nix
index bfa7ee538508..77ced58df604 100644
--- a/pkgs/by-name/_3/_3270font/package.nix
+++ b/pkgs/by-name/_3/_3270font/package.nix
@@ -10,7 +10,7 @@ stdenvNoCC.mkDerivation rec {
 
   src = fetchzip {
     url = "https://github.com/rbanffy/3270font/releases/download/v${version}/3270_fonts_d916271.zip";
-    sha256 = "sha256-Zi6Lp5+sqfjIaHmnaaemaw3i+hXq9mqIsK/81lTkwfM=";
+    hash = "sha256-Zi6Lp5+sqfjIaHmnaaemaw3i+hXq9mqIsK/81lTkwfM=";
     stripRoot = false;
   };
 
diff --git a/pkgs/by-name/_3/_3mux/package.nix b/pkgs/by-name/_3/_3mux/package.nix
index 8f72b9b32d97..2f04e922a5df 100644
--- a/pkgs/by-name/_3/_3mux/package.nix
+++ b/pkgs/by-name/_3/_3mux/package.nix
@@ -14,7 +14,7 @@ buildGoModule rec {
     owner = "aaronjanse";
     repo = "3mux";
     tag = "v${version}";
-    sha256 = "sha256-QT4QXTlJf2NfTqXE4GF759EoW6Ri12lxDyodyEFc+ag=";
+    hash = "sha256-QT4QXTlJf2NfTqXE4GF759EoW6Ri12lxDyodyEFc+ag=";
   };
 
   patches = [
diff --git a/pkgs/by-name/_3/_3proxy/package.nix b/pkgs/by-name/_3/_3proxy/package.nix
index c85a8cb392c2..c869e7e93aaa 100644
--- a/pkgs/by-name/_3/_3proxy/package.nix
+++ b/pkgs/by-name/_3/_3proxy/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     owner = "3proxy";
     repo = "3proxy";
     rev = version;
-    sha256 = "sha256-uy6flZ1a7o02pr5O0pgl9zCjh8mE9W5JxotJeBMB16A=";
+    hash = "sha256-uy6flZ1a7o02pr5O0pgl9zCjh8mE9W5JxotJeBMB16A=";
   };
 
   # They use 'install -s', that calls the native strip instead of the cross.
diff --git a/pkgs/by-name/_6/_6tunnel/package.nix b/pkgs/by-name/_6/_6tunnel/package.nix
index ac9b5d2f3881..3fe434e776dd 100644
--- a/pkgs/by-name/_6/_6tunnel/package.nix
+++ b/pkgs/by-name/_6/_6tunnel/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     owner = "wojtekka";
     repo = "6tunnel";
     rev = version;
-    sha256 = "sha256-ftTAFjHlXRrXH6co8bX0RY092lAmv15svZn4BKGVuq0=";
+    hash = "sha256-ftTAFjHlXRrXH6co8bX0RY092lAmv15svZn4BKGVuq0=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/by-name/_9/_915resolution/package.nix b/pkgs/by-name/_9/_915resolution/package.nix
index 681855bb2862..22bb91cc7314 100644
--- a/pkgs/by-name/_9/_915resolution/package.nix
+++ b/pkgs/by-name/_9/_915resolution/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://915resolution.mango-lang.org/915resolution-${version}.tar.gz";
-    sha256 = "0hmmy4kkz3x6yigz6hk99416ybznd67dpjaxap50nhay9f1snk5n";
+    hash = "sha256-tkyrg0teQQvKVV3J245p9i9vAklpQvNf9KaPPyfxtUI=";
   };
 
   patchPhase = "rm *.o";
diff --git a/pkgs/by-name/_9/_9menu/package.nix b/pkgs/by-name/_9/_9menu/package.nix
index 2329c41eaac7..7bf91858c5ca 100644
--- a/pkgs/by-name/_9/_9menu/package.nix
+++ b/pkgs/by-name/_9/_9menu/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
     owner = "arnoldrobbins";
     repo = "9menu";
     rev = "00cbf99c48dc580ca28f81ed66c89a98b7a182c8";
-    sha256 = "arca8Gbr4ytiCk43cifmNj7SUrDgn1XB26zAhZrVDs0=";
+    hash = "sha256-arca8Gbr4ytiCk43cifmNj7SUrDgn1XB26zAhZrVDs0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/_9/_9pfs/package.nix b/pkgs/by-name/_9/_9pfs/package.nix
index 7305505aecb2..accfd5f9976b 100644
--- a/pkgs/by-name/_9/_9pfs/package.nix
+++ b/pkgs/by-name/_9/_9pfs/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "ftrvxmtrx";
     repo = "9pfs";
     rev = version;
-    sha256 = "sha256-nlJ4Zh13T78r0Dn3Ky/XLhipeMbMFbn0qGCJnUCBd3Y=";
+    hash = "sha256-nlJ4Zh13T78r0Dn3Ky/XLhipeMbMFbn0qGCJnUCBd3Y=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/aa/aaa/package.nix b/pkgs/by-name/aa/aaa/package.nix
index d5c64c0b9953..4342bf56be9d 100644
--- a/pkgs/by-name/aa/aaa/package.nix
+++ b/pkgs/by-name/aa/aaa/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage rec {
     owner = "DomesticMoth";
     repo = "aaa";
     tag = "v${version}";
-    sha256 = "sha256-gIOlPjZOcmVLi9oOn4gBv6F+3Eq6t5b/3fKzoFqxclw=";
+    hash = "sha256-gIOlPjZOcmVLi9oOn4gBv6F+3Eq6t5b/3fKzoFqxclw=";
   };
 
   cargoHash = "sha256-CHX+Ugy4ND36cpxNEFpnqid6ALHMPXmfXi+D4aktPRk=";
diff --git a/pkgs/by-name/aa/aalib/package.nix b/pkgs/by-name/aa/aalib/package.nix
index 2dc9439397a8..83ac72ccc3f3 100644
--- a/pkgs/by-name/aa/aalib/package.nix
+++ b/pkgs/by-name/aa/aalib/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/aa-project/aalib-${version}.tar.gz";
-    sha256 = "1vkh19gb76agvh4h87ysbrgy82hrw88lnsvhynjf4vng629dmpgv";
+    hash = "sha256-+93akjDPbuKk9XBrSxHiGQrkX17aHwQJ3E+Zs14KcO4=";
   };
 
   outputs = [
diff --git a/pkgs/by-name/ab/abbaye-des-morts/package.nix b/pkgs/by-name/ab/abbaye-des-morts/package.nix
index e0905c31c0ca..7877eda9b061 100644
--- a/pkgs/by-name/ab/abbaye-des-morts/package.nix
+++ b/pkgs/by-name/ab/abbaye-des-morts/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nevat";
     repo = "abbayedesmorts-gpl";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-muJt1cml0nYdgl0v8cudpUXcdSntc49e6zICTCwzkks=";
+    hash = "sha256-muJt1cml0nYdgl0v8cudpUXcdSntc49e6zICTCwzkks=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/ab/abi-compliance-checker/package.nix b/pkgs/by-name/ab/abi-compliance-checker/package.nix
index 4351670a8c6e..0d65c260d781 100644
--- a/pkgs/by-name/ab/abi-compliance-checker/package.nix
+++ b/pkgs/by-name/ab/abi-compliance-checker/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "lvc";
     repo = "abi-compliance-checker";
     rev = version;
-    sha256 = "1f1f9j2nf9j83sfl2ljadch99v6ha8rq8xm7ax5akc05hjpyckij";
+    hash = "sha256-Mk7mr4QFsKlKV6d2hDNS0OyUIGtKUkGdHkgmZ4VMLrg=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/ab/abi-dumper/package.nix b/pkgs/by-name/ab/abi-dumper/package.nix
index 863a42df406d..ab83cee8b85d 100644
--- a/pkgs/by-name/ab/abi-dumper/package.nix
+++ b/pkgs/by-name/ab/abi-dumper/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "lvc";
     repo = "abi-dumper";
     rev = version;
-    sha256 = "sha256-BefDMeKHx4MNU6SyX5UpQnwdI+zqap7zunsgdWG/2xc=";
+    hash = "sha256-BefDMeKHx4MNU6SyX5UpQnwdI+zqap7zunsgdWG/2xc=";
   };
 
   patchPhase = ''
diff --git a/pkgs/by-name/ab/abootimg/package.nix b/pkgs/by-name/ab/abootimg/package.nix
index a1148560e271..f53e7c8a0c64 100644
--- a/pkgs/by-name/ab/abootimg/package.nix
+++ b/pkgs/by-name/ab/abootimg/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "ggrandou";
     repo = "abootimg";
     rev = "7e127fee6a3981f6b0a50ce9910267cd501e09d4";
-    sha256 = "1qgx9fxwhylgnixzkz2mzv2707f65qq7rar2rsqak536vhig1z9a";
+    hash = "sha256-Kv3wItxmlKmwziKrfDAuxh1wxP5V/Pl7tI96yLtL/eE=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/ac/accountsservice/package.nix b/pkgs/by-name/ac/accountsservice/package.nix
index 6401c52f0184..712a67625865 100644
--- a/pkgs/by-name/ac/accountsservice/package.nix
+++ b/pkgs/by-name/ac/accountsservice/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://www.freedesktop.org/software/accountsservice/accountsservice-${version}.tar.xz";
-    sha256 = "rdpM3q4k+gmS598///nv+nCQvjrCM6Pt/fadWpybkk8=";
+    hash = "sha256-rdpM3q4k+gmS598///nv+nCQvjrCM6Pt/fadWpybkk8=";
   };
 
   patches = [
diff --git a/pkgs/by-name/ac/acct/package.nix b/pkgs/by-name/ac/acct/package.nix
index 8fb0cb755837..f3681123cd49 100644
--- a/pkgs/by-name/ac/acct/package.nix
+++ b/pkgs/by-name/ac/acct/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnu/acct/acct-${version}.tar.gz";
-    sha256 = "0gv6m8giazshvgpvwbng98chpas09myyfw1zr2y7hqxib0mvy5ac";
+    hash = "sha256-TBW/K1ixY3i8yD9w531NQKsLGUrPLr7v21B/FR+qZj8=";
   };
 
   doCheck = true;
diff --git a/pkgs/by-name/ac/accuraterip-checksum/package.nix b/pkgs/by-name/ac/accuraterip-checksum/package.nix
index a72fa2f6ec48..88395a64f12e 100644
--- a/pkgs/by-name/ac/accuraterip-checksum/package.nix
+++ b/pkgs/by-name/ac/accuraterip-checksum/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     owner = "leo-bogert";
     repo = "accuraterip-checksum";
     tag = "version${version}";
-    sha256 = "1a6biy78jb094rifazn4a2g1dlhryg5q8p8gwj0a60ipl0vfb9bj";
+    hash = "sha256-cqXlNqA3AqOA5A9dhMvzGdIWnlDEfuViJgksiY6Py6g=";
   };
 
   buildInputs = [ libsndfile ];
diff --git a/pkgs/by-name/ac/ace/package.nix b/pkgs/by-name/ac/ace/package.nix
index 6b927e741c95..cba5d70c42ae 100644
--- a/pkgs/by-name/ac/ace/package.nix
+++ b/pkgs/by-name/ac/ace/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.dre.vanderbilt.edu/previous_versions/ACE-${version}.tar.bz2";
-    sha256 = "sha256-r+LRiu/u1qMcbrjkSr8ErnemX6zvhgvc5cLWu8AQhww=";
+    hash = "sha256-r+LRiu/u1qMcbrjkSr8ErnemX6zvhgvc5cLWu8AQhww=";
   };
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/ac/acme/package.nix b/pkgs/by-name/ac/acme/package.nix
index 0712590464f8..cd67eb525677 100644
--- a/pkgs/by-name/ac/acme/package.nix
+++ b/pkgs/by-name/ac/acme/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   src = fetchsvn {
     url = "svn://svn.code.sf.net/p/acme-crossass/code-0/trunk";
     rev = "323";
-    sha256 = "1dzvip90yf1wg0fhfghn96dwrhg289d06b624px9a2wwy3vp5ryg";
+    hash = "sha256-z+dy9/CcC5X6JcIsA1pC4sHMm0kWPgcdeDw4D9KN+7c=";
   };
 
   sourceRoot = "${src.name}/src";
diff --git a/pkgs/by-name/ac/acpi/package.nix b/pkgs/by-name/ac/acpi/package.nix
index 4f4583a3d14b..abf0ecd07621 100644
--- a/pkgs/by-name/ac/acpi/package.nix
+++ b/pkgs/by-name/ac/acpi/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/acpiclient/${version}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-5kxuALU815dCfqMqFgUTQlsD7U8HdzP3Hx8J/zQPIws=";
+    hash = "sha256-5kxuALU815dCfqMqFgUTQlsD7U8HdzP3Hx8J/zQPIws=";
   };
 
   meta = {
diff --git a/pkgs/by-name/ac/acpid/package.nix b/pkgs/by-name/ac/acpid/package.nix
index 97a5416ab271..47985c542033 100644
--- a/pkgs/by-name/ac/acpid/package.nix
+++ b/pkgs/by-name/ac/acpid/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/acpid2/acpid-${version}.tar.xz";
-    sha256 = "sha256-LQlcjPy8hHyux0bWLNyNC/8ewbxy73xnTHIeBNpqszM=";
+    hash = "sha256-LQlcjPy8hHyux0bWLNyNC/8ewbxy73xnTHIeBNpqszM=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/by-name/ac/acpilight/package.nix b/pkgs/by-name/ac/acpilight/package.nix
index 737d1e5727ba..45fc95faa944 100644
--- a/pkgs/by-name/ac/acpilight/package.nix
+++ b/pkgs/by-name/ac/acpilight/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   src = fetchgit {
     url = "https://gitlab.com/wavexx/acpilight.git";
     tag = "v${version}";
-    sha256 = "1r0r3nx6x6vkpal6vci0zaa1n9dfacypldf6k8fxg7919vzxdn1w";
+    hash = "sha256-PNjW/04hndcdmsY1ej1TriUblPogsm2ounObbrodGeQ=";
   };
 
   pyenv = python3.withPackages (
diff --git a/pkgs/by-name/ac/acpitool/package.nix b/pkgs/by-name/ac/acpitool/package.nix
index a8096c07a0c5..375146debc23 100644
--- a/pkgs/by-name/ac/acpitool/package.nix
+++ b/pkgs/by-name/ac/acpitool/package.nix
@@ -9,7 +9,7 @@ let
   acpitool-patch-051-4 =
     params:
     fetchpatch rec {
-      inherit (params) name sha256;
+      inherit (params) name hash;
       url = "https://salsa.debian.org/debian/acpitool/raw/33e2ef42a663de820457b212ea2925e506df3b88/debian/patches/${name}";
     };
 
@@ -20,33 +20,33 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/acpitool/acpitool-${version}.tar.bz2";
-    sha256 = "004fb6cd43102918b6302cf537a2db7ceadda04aef2e0906ddf230f820dad34f";
+    hash = "sha256-AE+2zUMQKRi2MCz1N6LbfOrdoErvLgkG3fIw+CDa008=";
   };
 
   patches = [
     (acpitool-patch-051-4 {
       name = "ac_adapter.patch";
-      sha256 = "0rn14vfv9x5gmwyvi6bha5m0n0pm4wbpg6h8kagmy3i1f8lkcfi8";
+      hash = "sha256-KDo2KXIhDl+fmgiadxcn9QILalFwmbg9r6/0tN0mwWY=";
     })
     (acpitool-patch-051-4 {
       name = "battery.patch";
-      sha256 = "190msm5cgqgammxp1j4dycfz206mggajm5904r7ifngkcwizh9m7";
+      hash = "sha256-pyb4I2fzWRdPJiCVKtV71QDxHfONyHB7rerhx0rVFaQ=";
     })
     (acpitool-patch-051-4 {
       name = "kernel3.patch";
-      sha256 = "1qb47iqnv09i7kgqkyk9prr0pvlx0yaip8idz6wc03wci4y4bffg";
+      hash = "sha256-z7lFPImMD8C4+S2iG5UHne4Lcr5p+onfPDGBbXE8ZOE=";
     })
     (acpitool-patch-051-4 {
       name = "wakeup.patch";
-      sha256 = "1mmzf8n4zsvc7ngn51map2v42axm9vaf8yknbd5amq148sjf027z";
+      hash = "sha256-/wjgpEYk4KpKW3Z65NROtStBtriqhmKfPWzrTyxyv9Y=";
     })
     (acpitool-patch-051-4 {
       name = "0001-Do-not-assume-fixed-line-lengths-for-proc-acpi-wakeu.patch";
-      sha256 = "10wwh7l3jbmlpa80fzdr18nscahrg5krl18pqwy77f7683mg937m";
+      hash = "sha256-9Yz06kDmuHM8xxcFmmd5GSqmLQq5fQeQurQuOeiBnIM=";
     })
     (acpitool-patch-051-4 {
       name = "typos.patch";
-      sha256 = "1178fqpk6sbqp1cyb1zf9qv7ahpd3pidgpid3bbpms7gyhqvvdpa";
+      hash = "sha256-6ra9MfTv6HrXGi3e1+Id7UJ1Nk7uh+VZuHhpMy926IQ=";
     })
   ];
 
diff --git a/pkgs/by-name/ac/acsccid/package.nix b/pkgs/by-name/ac/acsccid/package.nix
index 5e6864b1e21e..d53dec73a959 100644
--- a/pkgs/by-name/ac/acsccid/package.nix
+++ b/pkgs/by-name/ac/acsccid/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://sourceforge/acsccid/acsccid-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-KPYHWlSUpWjOL9hmbEifb0pRWZtE+8k5Dh3bSNPMxb0=";
+    hash = "sha256-KPYHWlSUpWjOL9hmbEifb0pRWZtE+8k5Dh3bSNPMxb0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ac/actkbd/package.nix b/pkgs/by-name/ac/actkbd/package.nix
index bd838c13f50a..269d8ca8108d 100644
--- a/pkgs/by-name/ac/actkbd/package.nix
+++ b/pkgs/by-name/ac/actkbd/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://users.softlab.ece.ntua.gr/~thkala/projects/actkbd/files/actkbd-${version}.tar.bz2";
-    sha256 = "1ipb7k5q7k7p54is96ij2n74jfa6xc0llb9lpjwxhsqviqxn9slm";
+    hash = "sha256-lepkO44ba9i5vDQtSgHrRjlJjhUymqQjKffMg8s868Y=";
   };
 
   preConfigure = ''
diff --git a/pkgs/by-name/ad/adafruit-ampy/package.nix b/pkgs/by-name/ad/adafruit-ampy/package.nix
index 74e7d8239d18..ccb0c178488f 100644
--- a/pkgs/by-name/ad/adafruit-ampy/package.nix
+++ b/pkgs/by-name/ad/adafruit-ampy/package.nix
@@ -11,7 +11,7 @@ python3.pkgs.buildPythonApplication rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "f4cba36f564096f2aafd173f7fbabb845365cc3bb3f41c37541edf98b58d3976";
+    hash = "sha256-9Mujb1ZAlvKq/Rc/f7q7hFNlzDuz9Bw3VB7fmLWNOXY=";
   };
 
   build-system = with python3.pkgs; [
diff --git a/pkgs/by-name/ad/adaptivecpp/package.nix b/pkgs/by-name/ad/adaptivecpp/package.nix
index a59389109be1..44d83cf93504 100644
--- a/pkgs/by-name/ad/adaptivecpp/package.nix
+++ b/pkgs/by-name/ad/adaptivecpp/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "AdaptiveCpp";
     repo = "AdaptiveCpp";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-vXfw8+xn3/DYxUKp3QGdQ8sEbDwyk+8jDCyuvQOXigc=";
+    hash = "sha256-vXfw8+xn3/DYxUKp3QGdQ8sEbDwyk+8jDCyuvQOXigc=";
   };
 
   # do not use old FindCUDA cmake module
diff --git a/pkgs/by-name/ad/adbfs-rootless/package.nix b/pkgs/by-name/ad/adbfs-rootless/package.nix
index 73c2a9b5e07e..6cf30f5c3742 100644
--- a/pkgs/by-name/ad/adbfs-rootless/package.nix
+++ b/pkgs/by-name/ad/adbfs-rootless/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "spion";
     repo = "adbfs-rootless";
     rev = "fd56381af4dc9ae2f09b904c295686871a46ed0f";
-    sha256 = "atiVjRfqvhTlm8Q+3iTNNPQiNkLIaHDLg5HZDJvpl2Q=";
+    hash = "sha256-atiVjRfqvhTlm8Q+3iTNNPQiNkLIaHDLg5HZDJvpl2Q=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/ad/addlicense/package.nix b/pkgs/by-name/ad/addlicense/package.nix
index 72e31757a088..9e438c2cb0de 100644
--- a/pkgs/by-name/ad/addlicense/package.nix
+++ b/pkgs/by-name/ad/addlicense/package.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
     owner = "google";
     repo = "addlicense";
     tag = "v${version}";
-    sha256 = "sha256-SM2fPfSqtc6LO+6Uk/sb/IMThXdE8yvk52jK3vF9EfE=";
+    hash = "sha256-SM2fPfSqtc6LO+6Uk/sb/IMThXdE8yvk52jK3vF9EfE=";
   };
 
   vendorHash = "sha256-2mncc21ecpv17Xp8PA9GIodoaCxNBacbbya/shU8T9Y=";
diff --git a/pkgs/by-name/ad/adementary-theme/package.nix b/pkgs/by-name/ad/adementary-theme/package.nix
index 9c844a14655f..d4a85519ca21 100644
--- a/pkgs/by-name/ad/adementary-theme/package.nix
+++ b/pkgs/by-name/ad/adementary-theme/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     owner = "hrdwrrsk";
     repo = "adementary-theme";
     rev = version;
-    sha256 = "14y5s18g9r2c1ciw1skfksn09gvqgy8vjvwbr0z8gacf0jc2apqk";
+    hash = "sha256-E18lmASOqYc+yItvuZF/eL8ErJ5u6sAjC0zk9FDQxZM=";
   };
 
   preBuild = ''
diff --git a/pkgs/by-name/ad/adreaper/package.nix b/pkgs/by-name/ad/adreaper/package.nix
index 02900efa7390..f1d05897c376 100644
--- a/pkgs/by-name/ad/adreaper/package.nix
+++ b/pkgs/by-name/ad/adreaper/package.nix
@@ -13,7 +13,7 @@ buildGoModule rec {
     owner = "AidenPearce369";
     repo = "ADReaper";
     rev = "ADReaperv${version}";
-    sha256 = "sha256-+FCb5TV9MUcRyex2M4rn2RhcIsXQFbtm1T4r7MpcRQs=";
+    hash = "sha256-+FCb5TV9MUcRyex2M4rn2RhcIsXQFbtm1T4r7MpcRQs=";
   };
 
   vendorHash = "sha256-lU39kj/uz0l7Rodsu6+UMv2o579eu1KUbutUNZni7bM=";
diff --git a/pkgs/by-name/ad/adriconf/package.nix b/pkgs/by-name/ad/adriconf/package.nix
index 521d3b40e557..2335d7cb41af 100644
--- a/pkgs/by-name/ad/adriconf/package.nix
+++ b/pkgs/by-name/ad/adriconf/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     owner = "mesa";
     repo = "adriconf";
     tag = "v${version}";
-    sha256 = "sha256-0XTsYeS4tNAnGhuJ81fmjHhFS6fVq1lirui5b+ojxTQ=";
+    hash = "sha256-0XTsYeS4tNAnGhuJ81fmjHhFS6fVq1lirui5b+ojxTQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ae/aeolus/package.nix b/pkgs/by-name/ae/aeolus/package.nix
index 958fed5b073e..bcfee2f27f41 100644
--- a/pkgs/by-name/ae/aeolus/package.nix
+++ b/pkgs/by-name/ae/aeolus/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-J9xrd/N4LrvGgi89Yj4ob4ZPUAEchrXJJQ+YVJ29Qhk=";
+    hash = "sha256-J9xrd/N4LrvGgi89Yj4ob4ZPUAEchrXJJQ+YVJ29Qhk=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index dfedcbf3dea0..916c30bac5fd 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${version}/AeroSpace-v${version}.zip";
-    sha256 = "sha256-6RyGw84GhGwULzN0ObjsB3nzRu1HYQS/qoCvzVWOYWQ=";
+    hash = "sha256-6RyGw84GhGwULzN0ObjsB3nzRu1HYQS/qoCvzVWOYWQ=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
diff --git a/pkgs/by-name/ae/aescrypt/package.nix b/pkgs/by-name/ae/aescrypt/package.nix
index 14cbc18efac5..ea5a7ba02922 100644
--- a/pkgs/by-name/ae/aescrypt/package.nix
+++ b/pkgs/by-name/ae/aescrypt/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://www.aescrypt.com/download/v3/linux/aescrypt-${version}.tgz";
-    sha256 = "sha256-4uGS0LReq5dI7+Wel7ZWzFXx+utZWi93q4TUSw7AhNI=";
+    hash = "sha256-4uGS0LReq5dI7+Wel7ZWzFXx+utZWi93q4TUSw7AhNI=";
   };
 
   NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-liconv";
diff --git a/pkgs/by-name/ae/aesfix/package.nix b/pkgs/by-name/ae/aesfix/package.nix
index 4a48a5c553e5..4442a11f3270 100644
--- a/pkgs/by-name/ae/aesfix/package.nix
+++ b/pkgs/by-name/ae/aesfix/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://citpsite.s3.amazonaws.com/memory-content/src/aesfix-${version}.tar.gz";
-    sha256 = "sha256-exd+h2yu5qrkjwEjEC8R32WUpzhIP5pH8sdv6BzARdQ=";
+    hash = "sha256-exd+h2yu5qrkjwEjEC8R32WUpzhIP5pH8sdv6BzARdQ=";
   };
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/ae/aeskeyfind/package.nix b/pkgs/by-name/ae/aeskeyfind/package.nix
index 5a472b82e7b6..a546095a6365 100644
--- a/pkgs/by-name/ae/aeskeyfind/package.nix
+++ b/pkgs/by-name/ae/aeskeyfind/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://citpsite.s3.amazonaws.com/memory-content/src/aeskeyfind-${version}.tar.gz";
-    sha256 = "sha256-FBflwbYehruVJ9sfW+4ZlaDuqCR12zy8iA4Ev3Bgg+Q=";
+    hash = "sha256-FBflwbYehruVJ9sfW+4ZlaDuqCR12zy8iA4Ev3Bgg+Q=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/ae/aespipe/package.nix b/pkgs/by-name/ae/aespipe/package.nix
index 14b4668a97bf..7c962a612049 100644
--- a/pkgs/by-name/ae/aespipe/package.nix
+++ b/pkgs/by-name/ae/aespipe/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/loop-aes/aespipe/aespipe-v${version}.tar.bz2";
-    sha256 = "sha256-RI/h5YYSwYSVFkXd2Sb8W9tk/E8vgox2bIKqESfpo+I=";
+    hash = "sha256-RI/h5YYSwYSVFkXd2Sb8W9tk/E8vgox2bIKqESfpo+I=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/ae/aewan/package.nix b/pkgs/by-name/ae/aewan/package.nix
index 9ebb2a4d1479..fb7dcf670df8 100644
--- a/pkgs/by-name/ae/aewan/package.nix
+++ b/pkgs/by-name/ae/aewan/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/aewan/${pname}-${version}.tar.gz";
-    sha256 = "5266dec5e185e530b792522821c97dfa5f9e3892d0dca5e881d0c30ceac21817";
+    hash = "sha256-UmbexeGF5TC3klIoIcl9+l+eOJLQ3KXogdDDDOrCGBc=";
   };
 
   patches = [
@@ -24,19 +24,19 @@ stdenv.mkDerivation rec {
     #  https://sourceforge.net/p/aewan/bugs/13/
     (fetchpatch {
       url = "https://sourceforge.net/p/aewan/bugs/13/attachment/aewan-cvs-ncurses-6.3.patch";
-      sha256 = "0pgpk1l3d6d5y37lvvavipwnmv9gmpfdy21jkz6baxhlkgf43r4p";
+      hash = "sha256-l+RB3JsUdrXMnzII39ytL+1q+Y1b7U3P8KWZNmiY910=";
       # patch is in CVS diff format, add 'a/' prefix
       extraPrefix = "";
     })
     # https://sourceforge.net/p/aewan/bugs/14/
     (fetchpatch {
       url = "https://sourceforge.net/p/aewan/bugs/14/attachment/aewan-1.0.01-fix-incompatible-function-pointer-types.patch";
-      sha256 = "sha256-NlnsOe/OCMXCrehBq20e0KOMcWt5rUv9fIvu9eoOMqw=";
+      hash = "sha256-NlnsOe/OCMXCrehBq20e0KOMcWt5rUv9fIvu9eoOMqw=";
     })
     # https://sourceforge.net/p/aewan/bugs/16/
     (fetchpatch {
       url = "https://sourceforge.net/p/aewan/bugs/16/attachment/implicit-function-declaration.patch";
-      sha256 = "sha256-RWFJRDaYoiQySkB2L09JHSX90zgIJ9q16IrPhg03Ruc=";
+      hash = "sha256-RWFJRDaYoiQySkB2L09JHSX90zgIJ9q16IrPhg03Ruc=";
       # patch is in CVS diff format, add 'a/' prefix
       extraPrefix = "";
     })
diff --git a/pkgs/by-name/af/afetch/package.nix b/pkgs/by-name/af/afetch/package.nix
index 8af8ed4438e0..ff53be6413c3 100644
--- a/pkgs/by-name/af/afetch/package.nix
+++ b/pkgs/by-name/af/afetch/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "13-CF";
     repo = "afetch";
     tag = "v${version}";
-    sha256 = "sha256-bHP3DJpgh89AaCX4c1tQGaZ/PiWjArED1rMdszFUq+U=";
+    hash = "sha256-bHP3DJpgh89AaCX4c1tQGaZ/PiWjArED1rMdszFUq+U=";
   };
 
   makeFlags = [
diff --git a/pkgs/by-name/af/afew/package.nix b/pkgs/by-name/af/afew/package.nix
index f9d14a814bd4..970ee057cb94 100644
--- a/pkgs/by-name/af/afew/package.nix
+++ b/pkgs/by-name/af/afew/package.nix
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0wpfqbqjlfb9z0hafvdhkm7qw56cr9kfy6n8vb0q42dwlghpz1ff";
+    hash = "sha256-zoV/4aO8CYLB2sga72bKzBSOT52wbacg+Gk5KvHC7nI=";
   };
 
   nativeBuildInputs = with python3Packages; [
diff --git a/pkgs/by-name/af/afflib/package.nix b/pkgs/by-name/af/afflib/package.nix
index cee4a263a09c..5ba299d1162e 100644
--- a/pkgs/by-name/af/afflib/package.nix
+++ b/pkgs/by-name/af/afflib/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     owner = "sshock";
     repo = "AFFLIBv3";
     tag = "v${version}";
-    sha256 = "sha256-CBDkeUzHnRBkLUYl0JuQcVnQWap0l7dAca1deZVoNDM=";
+    hash = "sha256-CBDkeUzHnRBkLUYl0JuQcVnQWap0l7dAca1deZVoNDM=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/by-name/af/afio/package.nix b/pkgs/by-name/af/afio/package.nix
index f2421773190d..4b5517915166 100644
--- a/pkgs/by-name/af/afio/package.nix
+++ b/pkgs/by-name/af/afio/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     owner = "kholtman";
     repo = "afio";
     tag = "v${version}";
-    sha256 = "1vbxl66r5rp5a1qssjrkfsjqjjgld1cq57c871gd0m4qiq9rmcfy";
+    hash = "sha256-3rGaE46YVNBeOIidgllo9EmJpXYzS61xUOXmko2hfe0=";
   };
 
   patches = [
diff --git a/pkgs/by-name/af/afterburn/package.nix b/pkgs/by-name/af/afterburn/package.nix
index 7dcaf8c0b2a8..1ff427b29d55 100644
--- a/pkgs/by-name/af/afterburn/package.nix
+++ b/pkgs/by-name/af/afterburn/package.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage rec {
     owner = "coreos";
     repo = "afterburn";
     tag = "v${version}";
-    sha256 = "sha256-kMq3yoqIp2j5DRQFarEK9kss9DoVgAEkjUYJX5Ogu0g=";
+    hash = "sha256-kMq3yoqIp2j5DRQFarEK9kss9DoVgAEkjUYJX5Ogu0g=";
   };
 
   cargoHash = "sha256-pWt2+SptdTiP4/oROw38qc6ekfbVWOf86BR18QC+ZPU=";
diff --git a/pkgs/by-name/af/afuse/package.nix b/pkgs/by-name/af/afuse/package.nix
index 91d04ad73613..3fb599aad402 100644
--- a/pkgs/by-name/af/afuse/package.nix
+++ b/pkgs/by-name/af/afuse/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "pcarrier";
     repo = "afuse";
     tag = "v${version}";
-    sha256 = "sha256-KpysJRvDx+12BSl9pIGRqbJAM4W1NbzxMgDycGCr2RM=";
+    hash = "sha256-KpysJRvDx+12BSl9pIGRqbJAM4W1NbzxMgDycGCr2RM=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ag/agave/package.nix b/pkgs/by-name/ag/agave/package.nix
index e0fb5f0e508b..dd9319e737f9 100644
--- a/pkgs/by-name/ag/agave/package.nix
+++ b/pkgs/by-name/ag/agave/package.nix
@@ -12,7 +12,7 @@ let
     name: hash:
     fetchurl {
       url = "https://github.com/agarick/agave/releases/download/v${version}/Agave-${name}.ttf";
-      sha256 = hash;
+      hash = hash;
       name = "Agave-${name}.ttf";
     };
   # There are slashed variants, but with same name so only bundle the default versions for now:
diff --git a/pkgs/by-name/ag/agdsn-zsh-config/package.nix b/pkgs/by-name/ag/agdsn-zsh-config/package.nix
index f7ee3274653b..79e436a37143 100644
--- a/pkgs/by-name/ag/agdsn-zsh-config/package.nix
+++ b/pkgs/by-name/ag/agdsn-zsh-config/package.nix
@@ -12,7 +12,7 @@ stdenvNoCC.mkDerivation rec {
     owner = "agdsn";
     repo = "agdsn-zsh-config";
     tag = "v${version}";
-    sha256 = "sha256-8POQPk/hsJBMJ/ZJe9XzVj7Rd7C2+QnpzgYbUR0s3Fc=";
+    hash = "sha256-8POQPk/hsJBMJ/ZJe9XzVj7Rd7C2+QnpzgYbUR0s3Fc=";
   };
 
   dontBuild = true;
diff --git a/pkgs/by-name/ag/agenix-cli/package.nix b/pkgs/by-name/ag/agenix-cli/package.nix
index 0de863247c48..6ccfd23c14cb 100644
--- a/pkgs/by-name/ag/agenix-cli/package.nix
+++ b/pkgs/by-name/ag/agenix-cli/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "cole-h";
     repo = "agenix-cli";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-eJp6t8h8uOP0YupYn8x6VAAmUbVrXypxNMGx4SK/6d8=";
+    hash = "sha256-eJp6t8h8uOP0YupYn8x6VAAmUbVrXypxNMGx4SK/6d8=";
   };
 
   cargoHash = "sha256-2xTkCdWKQVg8Sp0LDkC/LH9GYBXNpxdoLX30Ndz0muM=";
diff --git a/pkgs/by-name/ag/agi/package.nix b/pkgs/by-name/ag/agi/package.nix
index 2b4f1c180195..29b744c940cc 100644
--- a/pkgs/by-name/ag/agi/package.nix
+++ b/pkgs/by-name/ag/agi/package.nix
@@ -19,7 +19,7 @@ stdenvNoCC.mkDerivation rec {
 
   src = fetchzip {
     url = "https://github.com/google/agi/releases/download/${version}/agi-${version}-linux.zip";
-    sha256 = "sha256-Yawl6InBYSWNw3clHyGAeC2PVfXEzWmbd6vcYrqAPO0=";
+    hash = "sha256-Yawl6InBYSWNw3clHyGAeC2PVfXEzWmbd6vcYrqAPO0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ag/agkozak-zsh-prompt/package.nix b/pkgs/by-name/ag/agkozak-zsh-prompt/package.nix
index e9ff9c886a75..ab791836de16 100644
--- a/pkgs/by-name/ag/agkozak-zsh-prompt/package.nix
+++ b/pkgs/by-name/ag/agkozak-zsh-prompt/package.nix
@@ -12,7 +12,7 @@ stdenvNoCC.mkDerivation rec {
     owner = "agkozak";
     repo = "agkozak-zsh-prompt";
     tag = "v${version}";
-    sha256 = "sha256-FC9LIZaS6fV20qq6cJC/xQvfsM3DHXatVleH7yBgoNg=";
+    hash = "sha256-FC9LIZaS6fV20qq6cJC/xQvfsM3DHXatVleH7yBgoNg=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
index c1c9595eccac..ec5a686cd049 100644
--- a/pkgs/by-name/ag/agorakit/package.nix
+++ b/pkgs/by-name/ag/agorakit/package.nix
@@ -14,7 +14,7 @@ php82.buildComposerProject2 (finalAttrs: {
     owner = "agorakit";
     repo = "agorakit";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-YCHszRi+atEkaM9bHncpRtQsuiS6P22yKSqYzXq8flk=";
+    hash = "sha256-YCHszRi+atEkaM9bHncpRtQsuiS6P22yKSqYzXq8flk=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/ah/aha/package.nix b/pkgs/by-name/ah/aha/package.nix
index ebbdd7ca7348..bfdebbaf8ed9 100644
--- a/pkgs/by-name/ah/aha/package.nix
+++ b/pkgs/by-name/ah/aha/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   version = "0.5.1";
 
   src = fetchFromGitHub {
-    sha256 = "1gywad0rvvz3c5balz8cxsnx0562hj2ngzqyr8zsy2mb4pn0lpgv";
+    hash = "sha256-+10K7CWrCq8/yh7/Z4WEwhTQre4MfapWYePvnUFT3L8=";
     rev = version;
     repo = "aha";
     owner = "theZiz";
diff --git a/pkgs/by-name/ah/ahk_x11/shards.nix b/pkgs/by-name/ah/ahk_x11/shards.nix
index 2961987c9413..c19cf5773e0c 100644
--- a/pkgs/by-name/ah/ahk_x11/shards.nix
+++ b/pkgs/by-name/ah/ahk_x11/shards.nix
@@ -2,61 +2,61 @@
   atspi = {
     url = "https://github.com/phil294/atspi.cr.git";
     rev = "7aec8d3604313da415e54e654c1dc6b33ae05d8d";
-    sha256 = "1r6k9f00a2y406hqsgq0r58zlfmg3xbzqjmfh93nwqs4m6h0shml";
+    hash = "sha256-tEINoKlEY25Hgq5K/Fcfrzr6UckAP42hAcQLBYBL0+Q=";
   };
   cron_parser = {
     url = "https://github.com/kostya/cron_parser.git";
     rev = "v0.4.0";
-    sha256 = "17fgg2nvyx99v05l10h6cnxfr7swz8yaxhmnk4l47kg2spi8w90a";
+    hash = "sha256-CiSO4tXizUMombbCrjz6XJ/sumUGgkAL2Cl1v614z50=";
   };
   future = {
     url = "https://github.com/crystal-community/future.cr.git";
     rev = "v1.0.0";
-    sha256 = "1mji2djkrf4vxgs432kgkzxx54ybzk636789k2vsws3sf14l74i8";
+    hash = "sha256-KJJDSXB6aK63mAkdM8z8y5PS+59vikH065u4PGUTUdY=";
   };
   gi-crystal = {
     url = "https://github.com/hugopl/gi-crystal.git";
     rev = "v0.23.0";
-    sha256 = "0ykb7sy62036brix12sj416h6gx85liq2kivwkh2cmf71lk02cqr";
+    hash = "sha256-GTMBJg3HVSbg5DtOgSMtqD8DTSBSi9BjXmYAYbw+a3o=";
   };
   gtk3 = {
     url = "https://github.com/phil294/gtk3.cr.git";
     rev = "3e6cdc45c1c39d82c215b4cdf0bbb9b5598460e1";
-    sha256 = "0x25p85kp2f6gbsi36nyddhji7mmmqa7v4xs18bddf3kbgh72nw3";
+    hash = "sha256-g1tx4FtzuNYWCrqTfRSutZ4oYWvemhH1esaJOwu6RXQ=";
   };
   harfbuzz = {
     url = "https://github.com/hugopl/harfbuzz.cr.git";
     rev = "v0.2.0";
-    sha256 = "06wgqxwyib5416yp53j2iwcbr3bl4jjxb1flm7z103l365par694";
+    hash = "sha256-JJmsbjGDDhD+qdSF1aUkdI28GI9CjnK9CaSs6HnHjxs=";
   };
   notify = {
     url = "https://github.com/phil294/notify.cr.git";
     rev = "0c9880e6169e09f0db1cb40432e0b76651d15ad3";
-    sha256 = "1waasvhx4n817d8gqk3fza4ac4a9d71f80cfii5dbh2aqzhqf070";
+    hash = "sha256-4ACH4cdKwNVKjI4B5MJpSRGmiPpuTPxQOwFZ0uHWSvE=";
   };
   pango = {
     url = "https://github.com/hugopl/pango.cr.git";
     rev = "v0.3.1";
-    sha256 = "0xlf127flimnll875mcq92q7xsi975rrgdpcpmnrwllhdhfx9qmv";
+    hash = "sha256-u+LUHWyQUp5tvey2l3M5Kep+sEiY1XIQpbZG6o4IjnY=";
   };
   tasker = {
     url = "https://github.com/spider-gazelle/tasker.git";
     rev = "v2.1.4";
-    sha256 = "0254sl279nrw5nz43dz5gm89ah1zrw5bvxfma81navpx5gfg9pyb";
+    hash = "sha256-y9/03Cv9bmUDUtX1vQrPP0CVUH3lt0G+LTzbdATVpAg=";
   };
   x11 = {
     url = "https://github.com/phil294/x11-cr.git";
     rev = "5a937d647d8eac29106602fcdeb161a78eb3d59d";
-    sha256 = "11rflkxrg1dl5c80llwan4qs47ir7w7lgqdmhy2z907kxbrfkznr";
+    hash = "sha256-2f7p8urzgPSFh7XhRw8/OR6iMbGKUwoQK7SFl/ukLoc=";
   };
   x_do = {
     url = "https://github.com/phil294/x_do.cr.git";
     rev = "94f755a4f18a9a9820e9738b371cbe6b49731926";
-    sha256 = "099mrhyb8kly6isk7xr1mzxbxfm4xizmyyw2ylmlx4ywynz9iyl6";
+    hash = "sha256-hvqYvvXck04r9YJ7X3/spLq++q8h9zN1NJ5OtDzMNSU=";
   };
   xtst = {
     url = "https://github.com/phil294/xtst-cr.git";
     rev = "f731b708e1789d039258ecd62f7b0d1107a00b78";
-    sha256 = "1vhzn1ck7ifkvhw5f9kpljsa278va039wa6f3hhd8w6gr2zqvzk8";
+    hash = "sha256-aP6Nv8jPcNQgHM4ongZQGx2htKR3Jlc43NPFM1mwH+4=";
   };
 }
diff --git a/pkgs/by-name/ai/airwindows-lv2/package.nix b/pkgs/by-name/ai/airwindows-lv2/package.nix
index 6b6d3638fc21..f99cda70fb6c 100644
--- a/pkgs/by-name/ai/airwindows-lv2/package.nix
+++ b/pkgs/by-name/ai/airwindows-lv2/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "~hannes";
     repo = "airwindows-lv2";
     rev = "v${version}";
-    sha256 = "sha256-1GWkdNCn98ttsF2rPLZE0+GJdatgkLewFQyx9Frr2sM=";
+    hash = "sha256-1GWkdNCn98ttsF2rPLZE0+GJdatgkLewFQyx9Frr2sM=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ak/akira-unstable/package.nix b/pkgs/by-name/ak/akira-unstable/package.nix
index c053dd5c2362..9c55b9f2bd0c 100644
--- a/pkgs/by-name/ak/akira-unstable/package.nix
+++ b/pkgs/by-name/ak/akira-unstable/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     owner = "akiraux";
     repo = "Akira";
     tag = "v${version}";
-    sha256 = "sha256-qrqmSCwA0kQVFD1gzutks9gMr7My7nw/KJs/VPisa0w=";
+    hash = "sha256-qrqmSCwA0kQVFD1gzutks9gMr7My7nw/KJs/VPisa0w=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/al/alan/package.nix b/pkgs/by-name/al/alan/package.nix
index 4e05363c8886..e8eeec06b12a 100644
--- a/pkgs/by-name/al/alan/package.nix
+++ b/pkgs/by-name/al/alan/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "alan-if";
     repo = "alan";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-9F99rr7tdkaGPHtD92ecmUxO6xrjQDRhGtSTVbMLz30=";
+    hash = "sha256-9F99rr7tdkaGPHtD92ecmUxO6xrjQDRhGtSTVbMLz30=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/al/albatross/package.nix b/pkgs/by-name/al/albatross/package.nix
index d016fc18f944..edee20a78c0d 100644
--- a/pkgs/by-name/al/albatross/package.nix
+++ b/pkgs/by-name/al/albatross/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     repo = "Albatross";
     owner = "shimmerproject";
     tag = "v${version}";
-    sha256 = "0mq87n2hxy44nzr567av24n5nqjaljhi1afxrn3mpjqdbkq7lx88";
+    hash = "sha256-CHV68FwNy1uHzd2pEKGkSmJbLBFbHVPyt4T4DoU9CFc=";
   };
 
   dontBuild = true;
diff --git a/pkgs/by-name/al/alchemy/package.nix b/pkgs/by-name/al/alchemy/package.nix
index 658afb3da34f..c24372367ed3 100644
--- a/pkgs/by-name/al/alchemy/package.nix
+++ b/pkgs/by-name/al/alchemy/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://al.chemy.org/files/Alchemy-${version}.tar.gz";
-    sha256 = "0449bvdccgx1jqnws1bckzs4nv2d230523qs0jx015gi81s1q7li";
+    hash = "sha256-kR4cdEDxlQC6BBoPUcAQTWxL9J9sBc0tlqE/xtpeiRA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/al/aldo/package.nix b/pkgs/by-name/al/aldo/package.nix
index 18e9469dd65e..500890c3ad87 100644
--- a/pkgs/by-name/al/aldo/package.nix
+++ b/pkgs/by-name/al/aldo/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
   src = fetchgit {
     url = "git://git.savannah.gnu.org/${pname}.git";
     tag = "v${version}";
-    sha256 = "0swvdq0pw1msy40qkpn1ar9kacqjyrw2azvf2fy38y0svyac8z2i";
+    hash = "sha256-UXzElN8aeDS8E25/JXj2EjM1U1bB3okB8boGfgFum2s=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/by-name/al/alegreya-sans/package.nix b/pkgs/by-name/al/alegreya-sans/package.nix
index 72a982fa4734..c86823a9bd2a 100644
--- a/pkgs/by-name/al/alegreya-sans/package.nix
+++ b/pkgs/by-name/al/alegreya-sans/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "huertatipografica";
     repo = "Alegreya-Sans";
     tag = "v${version}";
-    sha256 = "0xz5lq9fh0pj02ifazhddzh792qkxkz1z6ylj26d93wshc90jl5g";
+    hash = "sha256-r1AJEoOaj9SMkNSbH/7sE4t04G8NfuWiAPIC6BKm5Xc=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/al/alertmanager-irc-relay/package.nix b/pkgs/by-name/al/alertmanager-irc-relay/package.nix
index 290f571b78ef..34584e1a8dd1 100644
--- a/pkgs/by-name/al/alertmanager-irc-relay/package.nix
+++ b/pkgs/by-name/al/alertmanager-irc-relay/package.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
     owner = "google";
     repo = "alertmanager-irc-relay";
     tag = "v${version}";
-    sha256 = "sha256-Rl7o2QPa/IU1snlx/LiJxQok9pnkw9XANnJsu41vNlY=";
+    hash = "sha256-Rl7o2QPa/IU1snlx/LiJxQok9pnkw9XANnJsu41vNlY=";
   };
 
   vendorHash = "sha256-KX+TR0n14+95lldF+0KUo5DbqOKpUDaZNuKMBf0KHFQ=";
diff --git a/pkgs/by-name/al/alglib/package.nix b/pkgs/by-name/al/alglib/package.nix
index f0044b3198db..74929bcb34df 100644
--- a/pkgs/by-name/al/alglib/package.nix
+++ b/pkgs/by-name/al/alglib/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://www.alglib.net/translator/re/alglib-${version}.cpp.gpl.tgz";
-    sha256 = "sha256-czgBhziKjAO17ZwXChsjOazIaNODRrGyswhc4j4/T9s=";
+    hash = "sha256-czgBhziKjAO17ZwXChsjOazIaNODRrGyswhc4j4/T9s=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/al/align/package.nix b/pkgs/by-name/al/align/package.nix
index af515edd6518..adf1c7504ad0 100644
--- a/pkgs/by-name/al/align/package.nix
+++ b/pkgs/by-name/al/align/package.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
     owner = "Guitarbum722";
     repo = "align";
     tag = "v${version}";
-    sha256 = "17gs3417633z71kc6l5zqg4b3rjhpn2v8qs8rnfrk4nbwzz4nrq3";
+    hash = "sha256-A2dL/ufLkpmdzUhjtIW9UOaxyMO/UMNmOH8McwIZ+p0=";
   };
 
   vendorHash = null;
diff --git a/pkgs/by-name/al/almanah/package.nix b/pkgs/by-name/al/almanah/package.nix
index 3a08d10ab794..76edcdda80c4 100644
--- a/pkgs/by-name/al/almanah/package.nix
+++ b/pkgs/by-name/al/almanah/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/almanah/${lib.versions.majorMinor version}/almanah-${version}.tar.xz";
-    sha256 = "DywW6Gkohf0lrX3Mw/UawrS4h2JOaOfqH2SulHkxlFI=";
+    hash = "sha256-DywW6Gkohf0lrX3Mw/UawrS4h2JOaOfqH2SulHkxlFI=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
index e36add0cc407..66d1d3f41a32 100644
--- a/pkgs/by-name/al/altair/package.nix
+++ b/pkgs/by-name/al/altair/package.nix
@@ -11,7 +11,7 @@ let
 
   src = fetchurl {
     url = "https://github.com/imolorhe/altair/releases/download/v${version}/altair_${version}_x86_64_linux.AppImage";
-    sha256 = "sha256-P0CVJFafrsvWzDWyJZEds812m3yUDpo4eocysEIQqrw=";
+    hash = "sha256-P0CVJFafrsvWzDWyJZEds812m3yUDpo4eocysEIQqrw=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
diff --git a/pkgs/by-name/al/alttab/package.nix b/pkgs/by-name/al/alttab/package.nix
index 15ff4dad4d80..756b16c85066 100644
--- a/pkgs/by-name/al/alttab/package.nix
+++ b/pkgs/by-name/al/alttab/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     owner = "sagb";
     repo = "alttab";
     tag = "v${version}";
-    sha256 = "sha256-1+hk0OeSriXPyefv3wOgeiW781PL4VP5Luvt+RS5jmg=";
+    hash = "sha256-1+hk0OeSriXPyefv3wOgeiW781PL4VP5Luvt+RS5jmg=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/al/alure/package.nix b/pkgs/by-name/al/alure/package.nix
index 67a36b9b1534..784e7954a1ef 100644
--- a/pkgs/by-name/al/alure/package.nix
+++ b/pkgs/by-name/al/alure/package.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "1.2";
 
   src = fetchurl {
-    url = "http://kcat.strangesoft.net/alure-releases/alure-${version}.tar.bz2";
-    sha256 = "0w8gsyqki21s1qb2s5ac1kj08i6nc937c0rr08xbw9w9wvd6lpj6";
+    url = "https://web.archive.org/web/20190529213651if_/https://kcat.strangesoft.net/alure-releases/alure-${version}.tar.bz2";
+    hash = "sha256-Rl5q2uaJJ746AjkDdkZi1kQE5AxMFS0WDjqIOLHXD3E=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix b/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix
index 16906329437c..29f5712b6fe4 100644
--- a/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix
+++ b/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix
@@ -14,7 +14,7 @@ buildGoModule rec {
     owner = "awslabs";
     repo = "amazon-ecr-credential-helper";
     tag = "v${version}";
-    sha256 = "sha256-ZlGXcU3oh/90lP6AjeaFvroZGHUIm0TPoKiKaYMGifA=";
+    hash = "sha256-ZlGXcU3oh/90lP6AjeaFvroZGHUIm0TPoKiKaYMGifA=";
   };
 
   vendorHash = null;
diff --git a/pkgs/by-name/am/amazon-ecs-cli/package.nix b/pkgs/by-name/am/amazon-ecs-cli/package.nix
index 7242f8cf113a..e63f6a433ce6 100644
--- a/pkgs/by-name/am/amazon-ecs-cli/package.nix
+++ b/pkgs/by-name/am/amazon-ecs-cli/package.nix
@@ -12,12 +12,12 @@ stdenv.mkDerivation rec {
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchurl {
         url = "https://s3.amazonaws.com/amazon-ecs-cli/ecs-cli-linux-amd64-v${version}";
-        sha256 = "sEHwhirU2EYwtBRegiIvN4yr7VKtmy7e6xx5gZOkuY0=";
+        hash = "sha256-sEHwhirU2EYwtBRegiIvN4yr7VKtmy7e6xx5gZOkuY0=";
       }
     else if stdenv.hostPlatform.system == "x86_64-darwin" then
       fetchurl {
         url = "https://s3.amazonaws.com/amazon-ecs-cli/ecs-cli-darwin-amd64-v${version}";
-        sha256 = "1viala49sifpcmgn3jw24h5bkrlm4ffadjiqagbxj3lr0r78i9nm";
+        hash = "sha256-1aaITgaZDtnXUzjKppwjlea5CiSCy2FfZddFnYiiKu4=";
       }
     else
       throw "Architecture not supported";
diff --git a/pkgs/by-name/am/amber-theme/package.nix b/pkgs/by-name/am/amber-theme/package.nix
index 5ac30cd315d2..ab06d19a7e1f 100644
--- a/pkgs/by-name/am/amber-theme/package.nix
+++ b/pkgs/by-name/am/amber-theme/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     owner = "lassekongo83";
     repo = "amber-theme";
     tag = "v${version}";
-    sha256 = "sha256-OrdBeAD+gdIu6u8ESE9PtqYadSuJ8nx1Z8fB4D9y4W4=";
+    hash = "sha256-OrdBeAD+gdIu6u8ESE9PtqYadSuJ8nx1Z8fB4D9y4W4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/am/amber/package.nix b/pkgs/by-name/am/amber/package.nix
index 387ef38b6f7f..9631289d7b64 100644
--- a/pkgs/by-name/am/amber/package.nix
+++ b/pkgs/by-name/am/amber/package.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage rec {
     owner = "dalance";
     repo = "amber";
     tag = "v${version}";
-    sha256 = "sha256-q0o2PQngbDLumck27V0bIiB35zesn55Y+MwK2GjNVWo=";
+    hash = "sha256-q0o2PQngbDLumck27V0bIiB35zesn55Y+MwK2GjNVWo=";
   };
 
   cargoHash = "sha256-UFuWD3phcKuayQITd85Sou4ygDBMzjrR39vWrlseYJQ=";
diff --git a/pkgs/by-name/am/ameba-ls/shards.nix b/pkgs/by-name/am/ameba-ls/shards.nix
index db084ad68864..a39961638ad3 100644
--- a/pkgs/by-name/am/ameba-ls/shards.nix
+++ b/pkgs/by-name/am/ameba-ls/shards.nix
@@ -2,26 +2,26 @@
   ameba = {
     url = "https://github.com/crystal-ameba/ameba.git";
     rev = "a21dea0b44642f4fc87429283f8b0dd9f1e47a9f";
-    sha256 = "1kzr4ynd4r5w87y2czzrlir1dvqmv43ijm07804kgsy1g20k00fs";
+    hash = "sha256-2gEwgXjB6zcJQAdUGQfZFe8WcqT5fyb8Qbxk0qwn+c8=";
   };
   larimar = {
     url = "https://github.com/nobodywasishere/larimar.git";
     rev = "97d37e665f7189a7ec35f54fb65003a8438d6cf0";
-    sha256 = "0s5hnfdybwbfk8sbjzrly2p6xppc5niww14h9cx00xkm8m1rlyj2";
+    hash = "sha256-QnqaQ0V1dgA6S5AEzqMt7N5urvA0f7k0mm7x5ZuzsGg=";
   };
   lsprotocol = {
     url = "https://github.com/nobodywasishere/lsprotocol-crystal.git";
     rev = "28986890c7657af4aefea8355ca3f3c7fc2bc9dd";
-    sha256 = "0pccgq5g87mnvrhpgw3j22p3wgch8kp1svxcrbz2dha7zvgn65kj";
+    hash = "sha256-chZj3/5HwSb+yqxvHe5EkD0+rhBy8Hdh3rYe9Ap+jF0=";
   };
   rwlock = {
     url = "https://github.com/spider-gazelle/readers-writer.git";
     tag = "v1.0.7";
-    sha256 = "1cs4ang50cza7sb5zh94rl1ppwcn9z1l8jjcsshhy4w72wkbqyny";
+    hash = "sha256-3nq8JheHEw+h1kxKRMNPlvF7A80kwV+WPuozUJ5VRLM=";
   };
   tree_sitter = {
     url = "https://github.com/crystal-lang-tools/crystal-tree-sitter.git";
     rev = "1d46ca231a641b30b8e7fbbae7eba050f7717a9f";
-    sha256 = "16g0ii3b3pmpnwmx2iz9dr1865pgfka7a724dfj62csjavqm5i1k";
+    hash = "sha256-M8RS8VZSM2Gka0QcddR07xaDQm7pR9Ert7fesUaM4Jk=";
   };
 }
diff --git a/pkgs/by-name/am/amf-headers/package.nix b/pkgs/by-name/am/amf-headers/package.nix
index 29d5dc1bf9ef..c2b0388821ec 100644
--- a/pkgs/by-name/am/amf-headers/package.nix
+++ b/pkgs/by-name/am/amf-headers/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "GPUOpen-LibrariesAndSDKs";
     repo = "AMF";
     tag = "v${version}";
-    sha256 = "sha256-0PgWEq+329/EhI0/CgPsCkJ4CiTsFe56w2O+AcjVUdc=";
+    hash = "sha256-0PgWEq+329/EhI0/CgPsCkJ4CiTsFe56w2O+AcjVUdc=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/am/amidst/package.nix b/pkgs/by-name/am/amidst/package.nix
index 422b902f3076..8bb17051e1e3 100644
--- a/pkgs/by-name/am/amidst/package.nix
+++ b/pkgs/by-name/am/amidst/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     url = "https://github.com/toolbox4minecraft/amidst/releases/download/v${version}/amidst-v${
       lib.replaceStrings [ "." ] [ "-" ] version
     }.jar";
-    sha256 = "sha256-oecRjD7JUuvFym8N/hSE5cbAFQojS6yxOuxpwWRlW9M=";
+    hash = "sha256-oecRjD7JUuvFym8N/hSE5cbAFQojS6yxOuxpwWRlW9M=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/by-name/am/aml/package.nix b/pkgs/by-name/am/aml/package.nix
index 1c7e23294721..6410dc680170 100644
--- a/pkgs/by-name/am/aml/package.nix
+++ b/pkgs/by-name/am/aml/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "any1";
     repo = "aml";
     tag = "v${version}";
-    sha256 = "sha256-BX+MRqvnwwLPhz22m0gfJ2EkW31KQEi/YTgOCMcQk2Q=";
+    hash = "sha256-BX+MRqvnwwLPhz22m0gfJ2EkW31KQEi/YTgOCMcQk2Q=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/am/among-sus/package.nix b/pkgs/by-name/am/among-sus/package.nix
index b666073e0e7c..1dfdf77c1b19 100644
--- a/pkgs/by-name/am/among-sus/package.nix
+++ b/pkgs/by-name/am/among-sus/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
     owner = "~martijnbraam";
     repo = "among-sus";
     rev = "554e60bf52e3fa931661b9414189a92bb8f69d78";
-    sha256 = "0j1158nczhvy5i1ykvzvhlv4ndhibgng0dq1lw2bmi8q6k1q1s0w";
+    hash = "sha256-HOiAwzQYxboEpwE38OxbETZLNoX77+lDLH7DzywqIUg=";
   };
 
   patchPhase = ''
diff --git a/pkgs/by-name/am/amqpcat/shards.nix b/pkgs/by-name/am/amqpcat/shards.nix
index ccc12e229a95..879c373b997f 100644
--- a/pkgs/by-name/am/amqpcat/shards.nix
+++ b/pkgs/by-name/am/amqpcat/shards.nix
@@ -2,11 +2,11 @@
   amq-protocol = {
     url = "https://github.com/cloudamqp/amq-protocol.cr.git";
     tag = "v1.1.14";
-    sha256 = "1pr5h3lxfhjmarfqpvfldn8d6425g3i56k4p4szk2jkffa0z38nz";
+    hash = "sha256-36LxgXJuSjG/JpdMU+J4RRDTkG3U7YtdVlVC1+mAJd8=";
   };
   amqp-client = {
     url = "https://github.com/cloudamqp/amqp-client.cr.git";
     tag = "v1.2.3";
-    sha256 = "1pbiq5srni87hd8q2x3vs4s2hpajlzzlwgalgnmb35dcyih1ff9k";
+    hash = "sha256-MzkXYPSslbGqfVQ9Tv+nUl0oNNF7dIFRgwdFm3XBcd0=";
   };
 }
diff --git a/pkgs/by-name/am/amrnb/package.nix b/pkgs/by-name/am/amrnb/package.nix
index 0ebd741fdc9a..ff7eaa59cd55 100644
--- a/pkgs/by-name/am/amrnb/package.nix
+++ b/pkgs/by-name/am/amrnb/package.nix
@@ -10,12 +10,12 @@ stdenv.mkDerivation {
   version = "11.0.0.0";
   srcAmr = fetchurl {
     url = "https://www.3gpp.org/ftp/Specs/latest/Rel-11/26_series/26104-b00.zip";
-    sha256 = "1wf8ih0hk7w20vdlnw7jb7w73v15hbxgbvmq4wq7h2ghn0j8ppr3";
+    hash = "sha256-I9+LJLDwCXgwJ7ju9fqCJexx+FnycEvbBoKfCQGMyPE=";
   };
 
   src = fetchurl {
-    url = "http://www.penguin.cz/~utx/ftp/amr/amrnb-11.0.0.0.tar.bz2";
-    sha256 = "1qgiw02n2a6r32pimnd97v2jkvnw449xrqmaxiivjy2jcr5h141q";
+    url = "https://web.archive.org/web/20230317115833if_/http://www.penguin.cz/~utx/ftp/amr/amrnb-11.0.0.0.tar.bz2";
+    hash = "sha256-OJAAS2ZSeLlj7Kri3BMh3O4pxT6p2RqvGNkoYQXg8eE=";
   };
 
   nativeBuildInputs = [ unzip ];
diff --git a/pkgs/by-name/am/ams-lv2/package.nix b/pkgs/by-name/am/ams-lv2/package.nix
index 00b4916fe55e..5e2ec6c10985 100644
--- a/pkgs/by-name/am/ams-lv2/package.nix
+++ b/pkgs/by-name/am/ams-lv2/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     owner = "blablack";
     repo = "ams-lv2";
     rev = version;
-    sha256 = "1lz2mvk4gqsyf92yxd3aaldx0d0qi28h4rnnvsaz4ls0ccqm80nk";
+    hash = "sha256-0wJUMWNAU/KV3tZmApGIGDTQG1VqtO5Fcl7jR+au4tM=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/an/analog/package.nix b/pkgs/by-name/an/analog/package.nix
index add6dff6eebd..340e15a14b99 100644
--- a/pkgs/by-name/an/analog/package.nix
+++ b/pkgs/by-name/an/analog/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "c-amie";
     repo = "analog-ce";
     rev = version;
-    sha256 = "sha256-NCturEibnpl6+paUZezksHzP33WtAzfIolvBLeEHXjY=";
+    hash = "sha256-NCturEibnpl6+paUZezksHzP33WtAzfIolvBLeEHXjY=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/an/ananicy/package.nix b/pkgs/by-name/an/ananicy/package.nix
index bb8197bcc9b8..8e5fdfd4d0ce 100644
--- a/pkgs/by-name/an/ananicy/package.nix
+++ b/pkgs/by-name/an/ananicy/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
     owner = "nefelim4ag";
     repo = "ananicy";
     rev = "1e2cc9a62ba3b6793e59da66aa0039f89e1ad49f";
-    sha256 = "sha256-nHp47eYI36edka+cBMzayPHEflAzpgLx0VehhsyYpwI=";
+    hash = "sha256-nHp47eYI36edka+cBMzayPHEflAzpgLx0VehhsyYpwI=";
   };
 
   patches = [
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     # fix makefile destinations
     (fetchpatch {
       url = "https://github.com/Nefelim4ag/Ananicy/commit/dbda0f50670de3f249991706ef1cc107c5197a2f.patch";
-      sha256 = "sha256-vMcJxekg2QUbm253CLAv3tmo5kedSlw+/PI/LamNWwc=";
+      hash = "sha256-vMcJxekg2QUbm253CLAv3tmo5kedSlw+/PI/LamNWwc=";
       # only used for debian packaging. lets exclude it so the patch applies even when that file is changed
       excludes = [ "package.sh" ];
     })
diff --git a/pkgs/by-name/an/anarchism/package.nix b/pkgs/by-name/an/anarchism/package.nix
index 604efc0d403c..34228e770cd1 100644
--- a/pkgs/by-name/an/anarchism/package.nix
+++ b/pkgs/by-name/an/anarchism/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     owner = "debian";
     repo = "anarchism";
     rev = "debian/${version}";
-    sha256 = "04ylk0y5b3jml2awmyz7m1hnymni8y1n83m0k6ychdh0px8frhm5";
+    hash = "sha256-pcLsUL8ANsi8maAOZINH0VZvYajn+8qVoFWOVTyY1BM=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/an/anders/package.nix b/pkgs/by-name/an/anders/package.nix
index 9943da5a735d..16e81a33c10c 100644
--- a/pkgs/by-name/an/anders/package.nix
+++ b/pkgs/by-name/an/anders/package.nix
@@ -14,7 +14,7 @@ ocamlPackages.buildDunePackage rec {
     owner = "groupoid";
     repo = "anders";
     rev = version;
-    sha256 = "sha256-JUiZoo2rNLfgs94TlJqUNzul/7ODisCjSFAzhgSp1z4=";
+    hash = "sha256-JUiZoo2rNLfgs94TlJqUNzul/7ODisCjSFAzhgSp1z4=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/an/android-file-transfer/package.nix b/pkgs/by-name/an/android-file-transfer/package.nix
index 68c27eae9c3b..43f4a78c4a7c 100644
--- a/pkgs/by-name/an/android-file-transfer/package.nix
+++ b/pkgs/by-name/an/android-file-transfer/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     owner = "whoozle";
     repo = "android-file-transfer-linux";
     tag = "v${version}";
-    sha256 = "sha256-G+ErwZ/F8Cl8WLSzC+5LrEWWqNZL3xDMBvx/gjkgAXk=";
+    hash = "sha256-G+ErwZ/F8Cl8WLSzC+5LrEWWqNZL3xDMBvx/gjkgAXk=";
   };
 
   patches = [ ./darwin-dont-vendor-dependencies.patch ];
diff --git a/pkgs/by-name/an/angelscript/package.nix b/pkgs/by-name/an/angelscript/package.nix
index a84cc9910126..45be2eb5282a 100644
--- a/pkgs/by-name/an/angelscript/package.nix
+++ b/pkgs/by-name/an/angelscript/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://www.angelcode.com/angelscript/sdk/files/angelscript_${version}.zip";
-    sha256 = "sha256-sztdvNoQMX72fWKDU9gyRphM5vysEC1Nwq7RIeulLm8=";
+    hash = "sha256-sztdvNoQMX72fWKDU9gyRphM5vysEC1Nwq7RIeulLm8=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/an/angle-grinder/package.nix b/pkgs/by-name/an/angle-grinder/package.nix
index 1c345bd20da3..580b31ec22ba 100644
--- a/pkgs/by-name/an/angle-grinder/package.nix
+++ b/pkgs/by-name/an/angle-grinder/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage rec {
     owner = "rcoh";
     repo = "angle-grinder";
     tag = "v${version}";
-    sha256 = "sha256-1SZho04qJcNi84ZkDmxoVkLx9VJX04QINZQ6ZEoCq+c=";
+    hash = "sha256-1SZho04qJcNi84ZkDmxoVkLx9VJX04QINZQ6ZEoCq+c=";
   };
 
   cargoHash = "sha256-B7JFwFzE8ZvbTjCUZ6IEtjavPGkx3Nb9FMSPbNFqiuU=";
diff --git a/pkgs/by-name/an/angsd/package.nix b/pkgs/by-name/an/angsd/package.nix
index 3a63cced6076..0f4ca7eeb602 100644
--- a/pkgs/by-name/an/angsd/package.nix
+++ b/pkgs/by-name/an/angsd/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "ANGSD";
     repo = "angsd";
-    sha256 = "sha256-Ppxgy54pAnqJUzNX5c12NHjKTQyEEcPSpCEEVOyZ/LA=";
+    hash = "sha256-Ppxgy54pAnqJUzNX5c12NHjKTQyEEcPSpCEEVOyZ/LA=";
     rev = version;
   };
 
diff --git a/pkgs/by-name/an/anime-downloader/package.nix b/pkgs/by-name/an/anime-downloader/package.nix
index 5167e9414b94..d3567900305e 100644
--- a/pkgs/by-name/an/anime-downloader/package.nix
+++ b/pkgs/by-name/an/anime-downloader/package.nix
@@ -17,7 +17,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "anime-dl";
     repo = "anime-downloader";
     rev = version;
-    sha256 = "sha256-Uk2mtsSrb8fCD9JCFzvLBzMEB7ViVDrKPSOKy9ALJ6o=";
+    hash = "sha256-Uk2mtsSrb8fCD9JCFzvLBzMEB7ViVDrKPSOKy9ALJ6o=";
   };
 
   nativeBuildInputs = [ qt5.wrapQtAppsHook ];
diff --git a/pkgs/by-name/an/antiword/package.nix b/pkgs/by-name/an/antiword/package.nix
index 62fdbb93dbce..be3f4bacd602 100644
--- a/pkgs/by-name/an/antiword/package.nix
+++ b/pkgs/by-name/an/antiword/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
   version = "0.37";
 
   src = fetchurl {
-    url = "http://www.winfield.demon.nl/linux/antiword-${version}.tar.gz";
-    sha256 = "1b7mi1l20jhj09kyh0bq14qzz8vdhhyf35gzwsq43mn6rc7h0b4f";
+    url = "https://web.archive.org/web/20221117105329if_/http://www.winfield.demon.nl/linux/antiword-${version}.tar.gz";
+    hash = "sha256-jiwAD8vG1kGw5v+V4TyEbaP/MQl4AehnAhJKIGiI9aw=";
   };
 
   prePatch = ''
diff --git a/pkgs/by-name/an/anttweakbar/package.nix b/pkgs/by-name/an/anttweakbar/package.nix
index 441303c2e37d..ee94c5f32cd5 100644
--- a/pkgs/by-name/an/anttweakbar/package.nix
+++ b/pkgs/by-name/an/anttweakbar/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     url = "mirror://sourceforge/project/anttweakbar/AntTweakBar_${
       lib.replaceStrings [ "." ] [ "" ] version
     }.zip";
-    sha256 = "0z3frxpzf54cjs07m6kg09p7nljhr7140f4pznwi7srwq4cvgkpv";
+    hash = "sha256-+863GcE86xO5/Zc4QMLJUFJ7bgJvmnqAlowU92/Pbnw=";
   };
 
   postPatch = "cd src";
diff --git a/pkgs/by-name/ap/apache-directory-server/package.nix b/pkgs/by-name/ap/apache-directory-server/package.nix
index d53e816461ee..195a01a5f2f2 100644
--- a/pkgs/by-name/ap/apache-directory-server/package.nix
+++ b/pkgs/by-name/ap/apache-directory-server/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "mirror://apache/directory/apacheds/dist/${version}/apacheds-${version}.zip";
-    sha256 = "sha256-36kDvfSy5rt/3+nivEFTepnIKf6sX0NTgPRm28M+1v4=";
+    hash = "sha256-36kDvfSy5rt/3+nivEFTepnIKf6sX0NTgPRm28M+1v4=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/ap/apfelgrid/package.nix b/pkgs/by-name/ap/apfelgrid/package.nix
index 1ed9f0782e18..c156c03e2157 100644
--- a/pkgs/by-name/ap/apfelgrid/package.nix
+++ b/pkgs/by-name/ap/apfelgrid/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "nhartland";
     repo = "APFELgrid";
     tag = "v${version}";
-    sha256 = "0l0cyxd00kmb5aggzwsxg83ah0qiwav0shbxkxwrz3dvw78n89jk";
+    hash = "sha256-UyZk0eG7jZ95n31BDbbiEQOoBnpd8/+eKqtOAFr3DFA=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/by-name/ap/apg/package.nix b/pkgs/by-name/ap/apg/package.nix
index 6e9f75e175fe..f8f8aa475b13 100644
--- a/pkgs/by-name/ap/apg/package.nix
+++ b/pkgs/by-name/ap/apg/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
     owner = "wilx";
     repo = "apg";
     rev = "7ecdbac79156c8864fa3ff8d61e9f1eb264e56c2";
-    sha256 = "sha256-+7TrJACdm/i/pc0dsp8edEIOjx8cip+x0Qc2gONajSE=";
+    hash = "sha256-+7TrJACdm/i/pc0dsp8edEIOjx8cip+x0Qc2gONajSE=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/by-name/ap/apksigcopier/package.nix b/pkgs/by-name/ap/apksigcopier/package.nix
index 58ee87f22228..cf7c36387f30 100644
--- a/pkgs/by-name/ap/apksigcopier/package.nix
+++ b/pkgs/by-name/ap/apksigcopier/package.nix
@@ -17,7 +17,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "obfusk";
     repo = "apksigcopier";
     tag = "v${version}";
-    sha256 = "sha256-VuwSaoTv5qq1jKwgBTKd1y9RKUzz89n86Z4UBv7Q51o=";
+    hash = "sha256-VuwSaoTv5qq1jKwgBTKd1y9RKUzz89n86Z4UBv7Q51o=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ap/app2unit/package.nix b/pkgs/by-name/ap/app2unit/package.nix
index 0689a92a89e0..6628bdd87538 100644
--- a/pkgs/by-name/ap/app2unit/package.nix
+++ b/pkgs/by-name/ap/app2unit/package.nix
@@ -13,7 +13,7 @@ stdenvNoCC.mkDerivation rec {
     owner = "Vladimir-csp";
     repo = "app2unit";
     tag = "v${version}";
-    sha256 = "sha256-7eEVjgs+8k+/NLteSBKgn4gPaPLHC+3Uzlmz6XB0930=";
+    hash = "sha256-7eEVjgs+8k+/NLteSBKgn4gPaPLHC+3Uzlmz6XB0930=";
   };
 
   nativeBuildInputs = [ scdoc ];
diff --git a/pkgs/by-name/ap/appeditor/package.nix b/pkgs/by-name/ap/appeditor/package.nix
index c5265297083d..f3ed78ef46fa 100644
--- a/pkgs/by-name/ap/appeditor/package.nix
+++ b/pkgs/by-name/ap/appeditor/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     owner = "donadigo";
     repo = "appeditor";
     rev = version;
-    sha256 = "sha256-A0YasHw5osGrgUPiUPuRBnv1MR/Pth6jVHGEx/klOGY=";
+    hash = "sha256-A0YasHw5osGrgUPiUPuRBnv1MR/Pth6jVHGEx/klOGY=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
index 00e205035f8b..5dc0d71427c6 100644
--- a/pkgs/by-name/ap/appgate-sdp/package.nix
+++ b/pkgs/by-name/ap/appgate-sdp/package.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://bin.appgate-sdp.com/${lib.versions.majorMinor version}/client/appgate-sdp_${version}_amd64.deb";
-    sha256 = "sha256-xFpBC6X95C01wUfzJ3a0kMz898k6BItkpJLcUmfd7oY=";
+    hash = "sha256-xFpBC6X95C01wUfzJ3a0kMz898k6BItkpJLcUmfd7oY=";
   };
 
   # just patch interpreter
diff --git a/pkgs/by-name/ap/appindicator-sharp/package.nix b/pkgs/by-name/ap/appindicator-sharp/package.nix
index 40373d4e61af..f33ba2bf47bc 100644
--- a/pkgs/by-name/ap/appindicator-sharp/package.nix
+++ b/pkgs/by-name/ap/appindicator-sharp/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     owner = "stsundermann";
     repo = "appindicator-sharp";
     rev = version;
-    sha256 = "sha256:1i0vqbp05l29f5v9ygp7flm4s05pcnn5ivl578mxmhb51s7ncw6l";
+    hash = "sha256-1HBmjw5lwdorOoXuWKxltwBNKnXnPp92cUnQAu7CG8Q=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ap/appstream-glib/package.nix b/pkgs/by-name/ap/appstream-glib/package.nix
index 1bee0504fcb8..d1db620f3061 100644
--- a/pkgs/by-name/ap/appstream-glib/package.nix
+++ b/pkgs/by-name/ap/appstream-glib/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     owner = "hughsie";
     repo = "appstream-glib";
     rev = "${lib.replaceStrings [ "-" ] [ "_" ] pname}_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    sha256 = "sha256-3QFiOJ38talA0GGL++n+DaA/AN7l4LOZQ7BJV6o8ius=";
+    hash = "sha256-3QFiOJ38talA0GGL++n+DaA/AN7l4LOZQ7BJV6o8ius=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ap/appvm/package.nix b/pkgs/by-name/ap/appvm/package.nix
index 6b60aca231bc..2b8ef4eaaf12 100644
--- a/pkgs/by-name/ap/appvm/package.nix
+++ b/pkgs/by-name/ap/appvm/package.nix
@@ -28,7 +28,7 @@ buildGoModule rec {
     owner = "jollheef";
     repo = "appvm";
     tag = "v${version}";
-    sha256 = "sha256-n+YputGiNWSOYbwes/rjz0h3RWZONDTc8+LDc0La/KU=";
+    hash = "sha256-n+YputGiNWSOYbwes/rjz0h3RWZONDTc8+LDc0La/KU=";
   };
 
   vendorHash = "sha256-8eU+Mf5dxL/bAMMShXvj8I1Kdd4ysBTWvgYIXwLStPI=";
diff --git a/pkgs/by-name/ap/aprutil/package.nix b/pkgs/by-name/ap/aprutil/package.nix
index da6da9d000a7..b3d250534775 100644
--- a/pkgs/by-name/ap/aprutil/package.nix
+++ b/pkgs/by-name/ap/aprutil/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://apache/apr/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-pBB243EHRjJsOUUEKZStmk/KwM4Cd92P6gdv7DyXcrU=";
+    hash = "sha256-pBB243EHRjJsOUUEKZStmk/KwM4Cd92P6gdv7DyXcrU=";
   };
 
   patches = [
diff --git a/pkgs/by-name/ar/arc-kde-theme/package.nix b/pkgs/by-name/ar/arc-kde-theme/package.nix
index 2cc355efbe6d..541a5a8e2ee3 100644
--- a/pkgs/by-name/ar/arc-kde-theme/package.nix
+++ b/pkgs/by-name/ar/arc-kde-theme/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "PapirusDevelopmentTeam";
     repo = "arc-kde";
     rev = version;
-    sha256 = "sha256-dxk8YpJB4XaZHD/O+WvQUFKJD2TE38VZyC5orn4N7BA=";
+    hash = "sha256-dxk8YpJB4XaZHD/O+WvQUFKJD2TE38VZyC5orn4N7BA=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
diff --git a/pkgs/by-name/ar/arc-theme/package.nix b/pkgs/by-name/ar/arc-theme/package.nix
index d92f85e0c870..f7441f0a8890 100644
--- a/pkgs/by-name/ar/arc-theme/package.nix
+++ b/pkgs/by-name/ar/arc-theme/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     owner = "jnsh";
     repo = "arc-theme";
     rev = version;
-    sha256 = "sha256-7VmqsUCeG5GwmrVdt9BJj0eZ/1v+no/05KwGFb7E9ns=";
+    hash = "sha256-7VmqsUCeG5GwmrVdt9BJj0eZ/1v+no/05KwGFb7E9ns=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ar/archivy/package.nix b/pkgs/by-name/ar/archivy/package.nix
index d653960ed152..714533c4997a 100644
--- a/pkgs/by-name/ar/archivy/package.nix
+++ b/pkgs/by-name/ar/archivy/package.nix
@@ -14,7 +14,7 @@ let
         src = fetchPypi {
           pname = "WTForms";
           inherit version;
-          sha256 = "sha256-hhoTs65SHWcA2sOydxlwvTVKY7pwQ+zDqCtSiFlqGXI=";
+          hash = "sha256-hhoTs65SHWcA2sOydxlwvTVKY7pwQ+zDqCtSiFlqGXI=";
         };
 
         doCheck = false;
diff --git a/pkgs/by-name/ar/arduino-ci/package.nix b/pkgs/by-name/ar/arduino-ci/package.nix
index af301786fee7..1727e51e7b89 100644
--- a/pkgs/by-name/ar/arduino-ci/package.nix
+++ b/pkgs/by-name/ar/arduino-ci/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     owner = "pololu";
     repo = "arduino-ci";
     rev = "v${version}";
-    sha256 = "sha256-9RbBxgwsSQ7oGGKr1Vsn9Ug9AsacoRgvQgd9jbRQ034=";
+    hash = "sha256-9RbBxgwsSQ7oGGKr1Vsn9Ug9AsacoRgvQgd9jbRQ034=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/ar/arduino-mk/package.nix b/pkgs/by-name/ar/arduino-mk/package.nix
index eb03147af25b..b188433b7a6d 100644
--- a/pkgs/by-name/ar/arduino-mk/package.nix
+++ b/pkgs/by-name/ar/arduino-mk/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     owner = "sudar";
     repo = "Arduino-Makefile";
     rev = version;
-    sha256 = "0flpl97d2231gp51n3y4qvf3y1l8xzafi1sgpwc305vwc2h4dl2x";
+    hash = "sha256-XdBGoGB8FzAYv0+H6NTviAY/3MbEDxvKfWEI0U6ilzo=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ar/argo-rollouts/package.nix b/pkgs/by-name/ar/argo-rollouts/package.nix
index 9a91e8bce35e..1ef65edda5bc 100644
--- a/pkgs/by-name/ar/argo-rollouts/package.nix
+++ b/pkgs/by-name/ar/argo-rollouts/package.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
     owner = "argoproj";
     repo = "argo-rollouts";
     rev = "v${version}";
-    sha256 = "sha256-OCFbnBSFSXcbXHT48sS8REAt6CtNFPCNTIfKRBj19DM=";
+    hash = "sha256-OCFbnBSFSXcbXHT48sS8REAt6CtNFPCNTIfKRBj19DM=";
   };
 
   vendorHash = "sha256-2zarm9ZvPJ5uwEYvYI60uaN5MONKE8gd+i6TPHdD3PU=";
diff --git a/pkgs/by-name/ar/argocd-autopilot/package.nix b/pkgs/by-name/ar/argocd-autopilot/package.nix
index 3121f2648aa1..3de1b8c91f09 100644
--- a/pkgs/by-name/ar/argocd-autopilot/package.nix
+++ b/pkgs/by-name/ar/argocd-autopilot/package.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
     owner = "argoproj-labs";
     repo = "argocd-autopilot";
     rev = "v${version}";
-    sha256 = "sha256-ZJVlmZX/eQnOM2mlAe7DOyvykjgi5DHMqHoPAHPZlXM=";
+    hash = "sha256-ZJVlmZX/eQnOM2mlAe7DOyvykjgi5DHMqHoPAHPZlXM=";
   };
 
   vendorHash = "sha256-GzSkA8JO0LEVeGIRKkr1Ff1P8WhNIEvRmry91agYJRo=";
diff --git a/pkgs/by-name/ar/argparse/package.nix b/pkgs/by-name/ar/argparse/package.nix
index fdc58a33f769..44110af790f0 100644
--- a/pkgs/by-name/ar/argparse/package.nix
+++ b/pkgs/by-name/ar/argparse/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     owner = "p-ranav";
     repo = "argparse";
     rev = "v${version}";
-    sha256 = "sha256-w4IU8Yr+zPFOo7xR4YMHlqNJcEov4KU/ppDYrgsGlxM=";
+    hash = "sha256-w4IU8Yr+zPFOo7xR4YMHlqNJcEov4KU/ppDYrgsGlxM=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/ar/argus-clients/package.nix b/pkgs/by-name/ar/argus-clients/package.nix
index 11e5235bc1c8..f48786b726cf 100644
--- a/pkgs/by-name/ar/argus-clients/package.nix
+++ b/pkgs/by-name/ar/argus-clients/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://qosient.com/argus/src/${pname}-${version}.tar.gz";
-    sha256 = "sha256-uNTvi6zbrYHAivQMPkhlNCoqRW9GOkgKvCf3mInds80=";
+    hash = "sha256-uNTvi6zbrYHAivQMPkhlNCoqRW9GOkgKvCf3mInds80=";
   };
 
   env.NIX_CFLAGS_COMPILE = toString [ "-I${libtirpc.dev}/include/tirpc" ];
diff --git a/pkgs/by-name/ar/aria2/package.nix b/pkgs/by-name/ar/aria2/package.nix
index aaab59f0fb4c..69ed4dd53990 100644
--- a/pkgs/by-name/ar/aria2/package.nix
+++ b/pkgs/by-name/ar/aria2/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     owner = "aria2";
     repo = "aria2";
     rev = "release-${version}";
-    sha256 = "sha256-xbiNSg/Z+CA0x0DQfMNsWdA+TATyX6dCeW2Nf3L3Kfs=";
+    hash = "sha256-xbiNSg/Z+CA0x0DQfMNsWdA+TATyX6dCeW2Nf3L3Kfs=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/ar/aribb25/package.nix b/pkgs/by-name/ar/aribb25/package.nix
index 211d2c548b6a..ec5bafb66ae0 100644
--- a/pkgs/by-name/ar/aribb25/package.nix
+++ b/pkgs/by-name/ar/aribb25/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
     repo = "aribb25";
     # rev = version; FIXME: uncomment in next release
     rev = "c14938692b313b5ba953543fd94fd1cad0eeef18"; # 0.2.7 with build fixes
-    sha256 = "1kb9crfqib0npiyjk4zb63zqlzbhqm35nz8nafsvdjd71qbd2amp";
+    hash = "sha256-tyrRFg6nyba1UxZ9W0bFcH2K/zDrkyl9vBasiF1mac0=";
   };
 
   nativeBuildInputs = [
@@ -39,12 +39,12 @@ stdenv.mkDerivation {
       (fetchpatch {
         name = "make-cli-pipes-work-1.patch";
         url = url "0425184dbf3fdaf59854af5f530da88b2196a57b";
-        sha256 = "0ysm2jivpnqxz71vw1102616qxww2gx005i0c5lhi6jbajqsa1cd";
+        hash = "sha256-jQWlsVRLmghpYSAWAPoTnHdsghEgBL7D+R3bu6MUVXs=";
       })
       (fetchpatch {
         name = "make-cli-pipes-work-2.patch";
         url = url "cebabeab2bda065dca1c9f033b42d391be866d86";
-        sha256 = "1283kqv1r4rbaba0sv2hphkhcxgjkmh8ndlcd24fhx43nn63hd28";
+        hash = "sha256-SDQ4jLWDdOiIaIw2i2Cd8nUGJ7xQbA3UUiuTHDaeA4k=";
       })
     ];
 
diff --git a/pkgs/by-name/ar/armips/package.nix b/pkgs/by-name/ar/armips/package.nix
index 047ee07e522d..8d558789c332 100644
--- a/pkgs/by-name/ar/armips/package.nix
+++ b/pkgs/by-name/ar/armips/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     owner = "Kingcom";
     repo = "armips";
     rev = "v${version}";
-    sha256 = "sha256-L+Uxww/WtvDJn1xZqoqA6Pkzq/98sy1qTxZbv6eEjbA=";
+    hash = "sha256-L+Uxww/WtvDJn1xZqoqA6Pkzq/98sy1qTxZbv6eEjbA=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/ar/arp-scan/package.nix b/pkgs/by-name/ar/arp-scan/package.nix
index 3f41678c5b21..43368a9b24d0 100644
--- a/pkgs/by-name/ar/arp-scan/package.nix
+++ b/pkgs/by-name/ar/arp-scan/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "royhills";
     repo = "arp-scan";
     rev = version;
-    sha256 = "sha256-BS+ItZd6cSMX92M6XGYrIeAiCB2iBdvbMvKdLfwawLQ=";
+    hash = "sha256-BS+ItZd6cSMX92M6XGYrIeAiCB2iBdvbMvKdLfwawLQ=";
   };
 
   patches = [
diff --git a/pkgs/by-name/ar/arpack/package.nix b/pkgs/by-name/ar/arpack/package.nix
index 494e0c0db673..115e754ad2f4 100644
--- a/pkgs/by-name/ar/arpack/package.nix
+++ b/pkgs/by-name/ar/arpack/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "opencollab";
     repo = "arpack-ng";
     tag = finalAttrs.version;
-    sha256 = "sha256-HCvapLba8oLqx9I5+KDAU0s/dTmdWOEilS75i4gyfC0=";
+    hash = "sha256-HCvapLba8oLqx9I5+KDAU0s/dTmdWOEilS75i4gyfC0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ar/arpoison/package.nix b/pkgs/by-name/ar/arpoison/package.nix
index 5b6ec393016c..86218ced3b8a 100644
--- a/pkgs/by-name/ar/arpoison/package.nix
+++ b/pkgs/by-name/ar/arpoison/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "http://www.arpoison.net/arpoison-${version}.tar.gz";
-    sha256 = "0krhszx3s0qwfg4rma5a51ak71nnd9xfs2ibggc3hwiz506s2x37";
+    hash = "sha256-Z3ShDSg/cjjYeysK7Xpq1oYzVSiqqJrJcxwDPfrXME8=";
   };
 
   postPatch = "substituteInPlace Makefile --replace gcc cc";
diff --git a/pkgs/by-name/ar/arsenal/package.nix b/pkgs/by-name/ar/arsenal/package.nix
index 09a79fca6808..074ae03b09e7 100644
--- a/pkgs/by-name/ar/arsenal/package.nix
+++ b/pkgs/by-name/ar/arsenal/package.nix
@@ -14,7 +14,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "Orange-Cyberdefense";
     repo = "arsenal";
     tag = version;
-    sha256 = "sha256-C8DEB/xojU7vGvmeBF+PBD6KWMaJgwa7PpRS5+YzQ6c=";
+    hash = "sha256-C8DEB/xojU7vGvmeBF+PBD6KWMaJgwa7PpRS5+YzQ6c=";
   };
 
   build-system = with python3.pkgs; [
diff --git a/pkgs/by-name/at/atanks/package.nix b/pkgs/by-name/at/atanks/package.nix
index 3b86071d5bf9..9c9b7f68d24f 100644
--- a/pkgs/by-name/at/atanks/package.nix
+++ b/pkgs/by-name/at/atanks/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/project/atanks/atanks/${pname}-${version}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-vGse/J/H52JPrR2DUtcuknvg+6IWC7Jbtri9bGNwv0M=";
+    hash = "sha256-vGse/J/H52JPrR2DUtcuknvg+6IWC7Jbtri9bGNwv0M=";
   };
 
   buildInputs = [ allegro ];
diff --git a/pkgs/by-name/at/atlassian-cli/package.nix b/pkgs/by-name/at/atlassian-cli/package.nix
index 3e1d1ddcc3e3..cb05c9cc5dc9 100644
--- a/pkgs/by-name/at/atlassian-cli/package.nix
+++ b/pkgs/by-name/at/atlassian-cli/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "https://bobswift.atlassian.net/wiki/download/attachments/16285777/${pname}-${version}-distribution.zip";
-    sha256 = "sha256-55ydhprVC9NdDMUrKbpSAEQBb9zRYgwOc7k8aP4R89A=";
+    hash = "sha256-55ydhprVC9NdDMUrKbpSAEQBb9zRYgwOc7k8aP4R89A=";
   };
 
   tools = [
diff --git a/pkgs/by-name/at/atomicparsley/package.nix b/pkgs/by-name/at/atomicparsley/package.nix
index 75f736148ea2..7d15d9e07eb1 100644
--- a/pkgs/by-name/at/atomicparsley/package.nix
+++ b/pkgs/by-name/at/atomicparsley/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     owner = "wez";
     repo = "atomicparsley";
     rev = version;
-    sha256 = "sha256-VhrOMpGNMkNNYjcfCqlHI8gdApWr1ThtcxDwQ6gyV/g=";
+    hash = "sha256-VhrOMpGNMkNNYjcfCqlHI8gdApWr1ThtcxDwQ6gyV/g=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/by-name/at/ats-acc/package.nix b/pkgs/by-name/at/ats-acc/package.nix
index 9ad0d5fc217a..80c4bbf4e761 100644
--- a/pkgs/by-name/at/ats-acc/package.nix
+++ b/pkgs/by-name/at/ats-acc/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
     owner = "sparverius";
     repo = "ats-acc";
     rev = "2d49f4e76d0fe1f857ceb70deba4aed13c306dcb";
-    sha256 = "sha256-Wp39488YNL40GKp4KaJwhi75PsYP+gMtrZqAvs4Q/sw=";
+    hash = "sha256-Wp39488YNL40GKp4KaJwhi75PsYP+gMtrZqAvs4Q/sw=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/au/audiofile/package.nix b/pkgs/by-name/au/audiofile/package.nix
index 04233447d471..10cfd34298d2 100644
--- a/pkgs/by-name/au/audiofile/package.nix
+++ b/pkgs/by-name/au/audiofile/package.nix
@@ -12,10 +12,10 @@ let
     {
       name,
       debname,
-      sha256,
+      hash,
     }:
     fetchpatch {
-      inherit sha256 name;
+      inherit hash name;
       url = "https://salsa.debian.org/multimedia-team/audiofile/raw/debian/0.3.6-7/debian/patches/${debname}";
     };
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://audiofile.68k.org/audiofile-${version}.tar.gz";
-    sha256 = "0rb927zknk9kmhprd8rdr4azql4gn2dp75a36iazx2xhkbqhvind";
+    hash = "sha256-zcYN8Zqwi/5VNEOVc5uwj1D8Fckto5YvrDNNO/8RaWU=";
   };
 
   outputs = [
@@ -65,62 +65,62 @@ stdenv.mkDerivation rec {
     (fetchDebianPatch {
       name = "CVE-2017-6829.patch";
       debname = "04_clamp-index-values-to-fix-index-overflow-in-IMA.cpp.patch";
-      sha256 = "04qxl51i64c53v69q2kx61qdq474f4vapk8rq97cipj7yrar392m";
+      hash = "sha256-VaSRVfZH3shOwhnNqzZx5BDccDB9CpzMHoURE0OhHRM=";
     })
     (fetchDebianPatch {
       name = "CVE-2017-6827+CVE-2017-6828+CVE-2017-6832+CVE-2017-6835+CVE-2017-6837.patch";
       debname = "05_Always-check-the-number-of-coefficients.patch";
-      sha256 = "1ih03kfkabffi6ymp6832q470i28rsds78941vzqlshnqjb2nnxw";
+      hash = "sha256-vFsrlsQWaor/DiSho5vOSERwCBYDmVu9ic4tNd0cAMY=";
     })
     (fetchDebianPatch {
       name = "CVE-2017-6839.patch";
       debname = "06_Check-for-multiplication-overflow-in-MSADPCM-decodeSam.patch";
-      sha256 = "0a8s2z8rljlj03p7l1is9s4fml8vyzvyvfrh1m6xj5a8vbi635d0";
+      hash = "sha256-oJVh4tpIFdlNDTC77ff3G9HqiE46BnruAJJKmtEXGik=";
     })
     (fetchDebianPatch {
       name = "CVE-2017-6830+CVE-2017-6834+CVE-2017-6836+CVE-2017-6838.patch";
       debname = "07_Check-for-multiplication-overflow-in-sfconvert.patch";
-      sha256 = "0rfba8rkasl5ycvc0kqlzinkl3rvyrrjvjhpc45h423wmjk2za2l";
+      hash = "sha256-VKgvpqx8CAILYRfKLXP2Ow86bfwUT8A284VqNTNSy2U=";
     })
     (fetchDebianPatch {
       name = "audiofile-fix-multiplyCheckOverflow-signature.patch";
       debname = "08_Fix-signature-of-multiplyCheckOverflow.-It-returns-a-b.patch";
-      sha256 = "032p5jqp7q7jgc5axdnazz00zm7hd26z6m5j55ifs0sykr5lwldb";
+      hash = "sha256-q1FOS55eA+1iKbJU841o8NQPwP/Ktq4Ke/Lgc7EsVww=";
     })
     (fetchDebianPatch {
       name = "CVE-2017-6831.patch";
       debname = "09_Actually-fail-when-error-occurs-in-parseFormat.patch";
-      sha256 = "0csikmj8cbiy6cigg0rmh67jrr0sgm56dfrnrxnac3m9635nxlac";
+      hash = "sha256-TNFuyzCpDqZszza7Zkp9GuQsj4E1g/ciMz4uhmSdUTM=";
     })
     (fetchDebianPatch {
       name = "CVE-2017-6833.patch";
       debname = "10_Check-for-division-by-zero-in-BlockCodec-runPull.patch";
-      sha256 = "1rlislkjawq98bbcf1dgl741zd508wwsg85r37ca7pfdf6wgl6z7";
+      hash = "sha256-5xv6uHHN3aPYGbmgpzlHoLQfyKGvBcfWQglzJSfVkeY=";
     })
     (fetchDebianPatch {
       name = "CVE-2018-13440.patch";
       debname = "11_CVE-2018-13440.patch";
-      sha256 = "sha256-qDfjiBJ4QXgn8588Ra1X0ViH0jBjtFS/+2zEGIUIhuo=";
+      hash = "sha256-qDfjiBJ4QXgn8588Ra1X0ViH0jBjtFS/+2zEGIUIhuo=";
     })
     (fetchDebianPatch {
       name = "CVE-2018-17095.patch";
       debname = "12_CVE-2018-17095.patch";
-      sha256 = "sha256-FC89EFZuRLcj5x4wZVqUlitEMTRPSZk+qzQpIoVk9xY=";
+      hash = "sha256-FC89EFZuRLcj5x4wZVqUlitEMTRPSZk+qzQpIoVk9xY=";
     })
     (fetchDebianPatch {
       name = "CVE-2022-24599.patch";
       debname = "0013-Fix-CVE-2022-24599.patch";
-      sha256 = "sha256-DHJQ4B6cvKfSlXy66ZC5RNaCMDaygj8dWLZZhJnhw1E=";
+      hash = "sha256-DHJQ4B6cvKfSlXy66ZC5RNaCMDaygj8dWLZZhJnhw1E=";
     })
     (fetchDebianPatch {
       name = "1_CVE-2019-13147.patch";
       debname = "0014-Partial-fix-of-CVE-2019-13147.patch";
-      sha256 = "sha256-clb/XiIZbmttPr2dT9AZsbQ97W6lwifEwMO4l2ZEh0k=";
+      hash = "sha256-clb/XiIZbmttPr2dT9AZsbQ97W6lwifEwMO4l2ZEh0k=";
     })
     (fetchDebianPatch {
       name = "2_CVE-2019-13147.patch";
       debname = "0015-Partial-fix-of-CVE-2019-13147.patch";
-      sha256 = "sha256-JOZIw962ae7ynnjJXGO29i8tuU5Dhk67DmB0o5/vSf4=";
+      hash = "sha256-JOZIw962ae7ynnjJXGO29i8tuU5Dhk67DmB0o5/vSf4=";
     })
   ];
 
diff --git a/pkgs/by-name/au/audiothekar/package.nix b/pkgs/by-name/au/audiothekar/package.nix
index a653cf0324ec..37abb2993a17 100644
--- a/pkgs/by-name/au/audiothekar/package.nix
+++ b/pkgs/by-name/au/audiothekar/package.nix
@@ -15,7 +15,7 @@ buildDotnetModule rec {
     owner = "fxsth";
     repo = "audiothekar";
     tag = "v${version}";
-    sha256 = "sha256-DZ4E8numXJdkvX5WYM6cioW5J89YuD9Hi8NfK+Z39cY=";
+    hash = "sha256-DZ4E8numXJdkvX5WYM6cioW5J89YuD9Hi8NfK+Z39cY=";
   };
 
   projectFile = "Audiothekar.sln";
diff --git a/pkgs/by-name/au/audiowaveform/package.nix b/pkgs/by-name/au/audiowaveform/package.nix
index 4416dd8dd556..713d8023cb16 100644
--- a/pkgs/by-name/au/audiowaveform/package.nix
+++ b/pkgs/by-name/au/audiowaveform/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     owner = "bbc";
     repo = "audiowaveform";
     rev = version;
-    sha256 = "sha256-7pcYxl6m7mkoXGawA3gr8NTfkJlkgl+DtK79CA8dRec=";
+    hash = "sha256-7pcYxl6m7mkoXGawA3gr8NTfkJlkgl+DtK79CA8dRec=";
   };
 
   cmakeFlags = [
diff --git a/pkgs/by-name/au/augustus/package.nix b/pkgs/by-name/au/augustus/package.nix
index 262147c9ee17..5b1daa264008 100644
--- a/pkgs/by-name/au/augustus/package.nix
+++ b/pkgs/by-name/au/augustus/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     owner = "Keriew";
     repo = "augustus";
     rev = "v${version}";
-    sha256 = "sha256-UWJmxirRJJqvL4ZSjBvFepeKVvL77+WMp4YdZuFNEkg=";
+    hash = "sha256-UWJmxirRJJqvL4ZSjBvFepeKVvL77+WMp4YdZuFNEkg=";
   };
 
   patches = [ ./darwin-fixes.patch ];
diff --git a/pkgs/by-name/au/autofs5/package.nix b/pkgs/by-name/au/autofs5/package.nix
index 3b053f0d0165..039558dad143 100644
--- a/pkgs/by-name/au/autofs5/package.nix
+++ b/pkgs/by-name/au/autofs5/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://kernel/linux/daemons/autofs/v5/autofs-${version}.tar.xz";
-    sha256 = "sha256-h+avagN5S5Ri6lGXgeUOfSO198ks1Z4RQshdJJOzwks=";
+    hash = "sha256-h+avagN5S5Ri6lGXgeUOfSO198ks1Z4RQshdJJOzwks=";
   };
   patches = [
     (fetchpatch {
diff --git a/pkgs/by-name/au/automirror/package.nix b/pkgs/by-name/au/automirror/package.nix
index 8d8376542d28..dadc03ade5d5 100644
--- a/pkgs/by-name/au/automirror/package.nix
+++ b/pkgs/by-name/au/automirror/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     owner = "schlomo";
     repo = "automirror";
     rev = "v${version}";
-    sha256 = "1syyf7dcm8fbyw31cpgmacg80h7pg036dayaaf0svvdsk0hqlsch";
+    hash = "sha256-kGmKIZi67a2BU8qrZgZ490CAHlP1XRYG98uhytpx3us=";
   };
 
   patchPhase = "sed -i s#/usr##g Makefile";
diff --git a/pkgs/by-name/au/autopanosiftc/package.nix b/pkgs/by-name/au/autopanosiftc/package.nix
index 358bce7edefd..b2b4000e12b3 100644
--- a/pkgs/by-name/au/autopanosiftc/package.nix
+++ b/pkgs/by-name/au/autopanosiftc/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/hugin/autopano-sift-C-${version}.tar.gz";
-    sha256 = "0dqk8ff82gmy4v5ns5nr9gpzkc1p7c2y8c8fkid102r47wsjk44s";
+    hash = "sha256-mpApNT8kCxBanA4x5AU7N7D570vZFm3LJr4+gZxDEzc=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   patches = [
     (fetchurl {
       url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-gfx/autopano-sift-C/files/autopano-sift-C-2.5.1-lm.patch?id=dec60bb6900d6ebdaaa6aa1dcb845b30b739f9b5";
-      sha256 = "1bfcr5sps0ip9gl4jprji5jgf9wkczz6d2clsjjlbsy8r3ixi3lv";
+      hash = "sha256-m47Y48jI60Wl1JSJZv5nkyf3ZIkyX0noSzcCfXXJzK0=";
     })
   ];
 
diff --git a/pkgs/by-name/au/autorestic/package.nix b/pkgs/by-name/au/autorestic/package.nix
index 632cd25d7577..3db934b17759 100644
--- a/pkgs/by-name/au/autorestic/package.nix
+++ b/pkgs/by-name/au/autorestic/package.nix
@@ -13,7 +13,7 @@ buildGoModule rec {
     owner = "cupcakearmy";
     repo = "autorestic";
     rev = "v${version}";
-    sha256 = "sha256-rladzcW6l5eR6ICj4kKd4e2R9vRIV/1enCzHLFdQDlk=";
+    hash = "sha256-rladzcW6l5eR6ICj4kKd4e2R9vRIV/1enCzHLFdQDlk=";
   };
 
   vendorHash = "sha256-riAjjIrG00vJweaFHc3ArhaAQb08v6cYUJsNys4Hwio=";
diff --git a/pkgs/by-name/au/autorevision/package.nix b/pkgs/by-name/au/autorevision/package.nix
index 1fd604895e9c..dddf59fe2db5 100644
--- a/pkgs/by-name/au/autorevision/package.nix
+++ b/pkgs/by-name/au/autorevision/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/Autorevision/autorevision/releases/download/v%2F${version}/autorevision-${version}.tgz";
-    sha256 = "sha256-3ktLVC73m2xddq5BhxVKw/FJd6pZ5RVb7fv29dxUoRE=";
+    hash = "sha256-3ktLVC73m2xddq5BhxVKw/FJd6pZ5RVb7fv29dxUoRE=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/au/autossh/package.nix b/pkgs/by-name/au/autossh/package.nix
index a533e428dd0c..2c96263c58ef 100644
--- a/pkgs/by-name/au/autossh/package.nix
+++ b/pkgs/by-name/au/autossh/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://www.harding.motd.ca/autossh/${pname}-${version}.tgz";
-    sha256 = "0xqjw8df68f4kzkns5gcah61s5wk0m44qdk2z1d6388w6viwxhsz";
+    hash = "sha256-X8PO4zYcoWFa+GI2TEgFkxcdDFTsFW3nn8Qh4xriEnc=";
   };
 
   preConfigure = ''
diff --git a/pkgs/by-name/au/autotalent/package.nix b/pkgs/by-name/au/autotalent/package.nix
index 214c06fac565..8e2453737f20 100644
--- a/pkgs/by-name/au/autotalent/package.nix
+++ b/pkgs/by-name/au/autotalent/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "http://tombaran.info/${pname}-${version}.tar.gz";
-    sha256 = "19srnkghsdrxxlv2c7qimvyslxz63r97mkxfq78vbg654l3qz1a6";
+    hash = "sha256-RoWPByXFvLXRwa7PelIe5neq/a4RHyY27T03Dd+0Wac=";
   };
 
   makeFlags = [
diff --git a/pkgs/by-name/av/aviator/package.nix b/pkgs/by-name/av/aviator/package.nix
index 8322341497a2..ed38c042aa30 100644
--- a/pkgs/by-name/av/aviator/package.nix
+++ b/pkgs/by-name/av/aviator/package.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
     owner = "herrjulz";
     repo = "aviator";
     rev = "v${version}";
-    sha256 = "sha256-Oa4z8n+q7LKWMnwk+xj9UunzOa3ChaPBCTo828yYJGQ=";
+    hash = "sha256-Oa4z8n+q7LKWMnwk+xj9UunzOa3ChaPBCTo828yYJGQ=";
   };
 
   patches = [
diff --git a/pkgs/by-name/av/avidemux/package.nix b/pkgs/by-name/av/avidemux/package.nix
index b570d6036af6..3f03ebca2040 100644
--- a/pkgs/by-name/av/avidemux/package.nix
+++ b/pkgs/by-name/av/avidemux/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/avidemux/avidemux/${version}/avidemux_${version}.tar.gz";
-    sha256 = "sha256-d9m9yoaDzlfBkradIHz6t8+Sp3Wc4PY/o3tcjkKtPaI=";
+    hash = "sha256-d9m9yoaDzlfBkradIHz6t8+Sp3Wc4PY/o3tcjkKtPaI=";
   };
 
   patches = [
diff --git a/pkgs/by-name/av/avizo/package.nix b/pkgs/by-name/av/avizo/package.nix
index cbec1c25b6b2..a98d5130fc59 100644
--- a/pkgs/by-name/av/avizo/package.nix
+++ b/pkgs/by-name/av/avizo/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     owner = "misterdanb";
     repo = "avizo";
     rev = "5efaa22968b2cc1a3c15a304cac3f22ec2727b17";
-    sha256 = "sha256-KYQPHVxjvqKt4d7BabplnrXP30FuBQ6jQ1NxzR5U7qI=";
+    hash = "sha256-KYQPHVxjvqKt4d7BabplnrXP30FuBQ6jQ1NxzR5U7qI=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/av/avocode/package.nix b/pkgs/by-name/av/avocode/package.nix
index 9edb6cf583ac..3c4688ea748a 100644
--- a/pkgs/by-name/av/avocode/package.nix
+++ b/pkgs/by-name/av/avocode/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://media.avocode.com/download/avocode-app/${version}/avocode-${version}-linux.zip";
-    sha256 = "sha256-vNQT4jyMIIAk1pV3Hrp40nawFutWCv7xtwg2gU6ejy0=";
+    hash = "sha256-vNQT4jyMIIAk1pV3Hrp40nawFutWCv7xtwg2gU6ejy0=";
   };
 
   libPath = lib.makeLibraryPath (
diff --git a/pkgs/by-name/av/avrdude/package.nix b/pkgs/by-name/av/avrdude/package.nix
index 4d0b12f6cc8e..c23dfe07f43f 100644
--- a/pkgs/by-name/av/avrdude/package.nix
+++ b/pkgs/by-name/av/avrdude/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "avrdudes";
     repo = "avrdude";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-i1q0NQKVd/wiOm1Amop3hW+FWuefFOQCCivuEtEH38k=";
+    hash = "sha256-i1q0NQKVd/wiOm1Amop3hW+FWuefFOQCCivuEtEH38k=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/av/avro-c/package.nix b/pkgs/by-name/av/avro-c/package.nix
index ad598d511e08..84199a506b6c 100644
--- a/pkgs/by-name/av/avro-c/package.nix
+++ b/pkgs/by-name/av/avro-c/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://apache/avro/avro-${version}/c/avro-c-${version}.tar.gz";
-    sha256 = "sha256-dDM9QxB5w113DO9plstN4EBY0Z6BvQuaNjvP04V1A38=";
+    hash = "sha256-dDM9QxB5w113DO9plstN4EBY0Z6BvQuaNjvP04V1A38=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/av/avro-tools/package.nix b/pkgs/by-name/av/avro-tools/package.nix
index b4d831af3bf4..7fc1599ec155 100644
--- a/pkgs/by-name/av/avro-tools/package.nix
+++ b/pkgs/by-name/av/avro-tools/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "mirror://maven/org/apache/avro/avro-tools/${version}/${pname}-${version}.jar";
-    sha256 = "sha256-+OTQ2UWFLcL5HDv4j33LjKvADg/ClbuS6JPlSUXggIU=";
+    hash = "sha256-+OTQ2UWFLcL5HDv4j33LjKvADg/ClbuS6JPlSUXggIU=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/by-name/aw/aws-assume-role/package.nix b/pkgs/by-name/aw/aws-assume-role/package.nix
index 9a5556f8dd6e..03d94d42fdcb 100644
--- a/pkgs/by-name/aw/aws-assume-role/package.nix
+++ b/pkgs/by-name/aw/aws-assume-role/package.nix
@@ -17,7 +17,7 @@ buildGoModule rec {
     owner = "remind101";
     repo = "assume-role";
     tag = version;
-    sha256 = "sha256-7+9qi9lYzv1YCFhUyla+5Gqs5nBUiiazhFwiqHzMFd4=";
+    hash = "sha256-7+9qi9lYzv1YCFhUyla+5Gqs5nBUiiazhFwiqHzMFd4=";
   };
 
   deleteVendor = true;
diff --git a/pkgs/by-name/aw/aws-c-compression/package.nix b/pkgs/by-name/aw/aws-c-compression/package.nix
index 04ea9c4105bb..28bb9e6a19f2 100644
--- a/pkgs/by-name/aw/aws-c-compression/package.nix
+++ b/pkgs/by-name/aw/aws-c-compression/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "awslabs";
     repo = "aws-c-compression";
     rev = "v${version}";
-    sha256 = "sha256-gpru+hnppgLHhcPfVBOaMdcT6e8wUjZmY7Caaa/KAW4=";
+    hash = "sha256-gpru+hnppgLHhcPfVBOaMdcT6e8wUjZmY7Caaa/KAW4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/aw/aws-checksums/package.nix b/pkgs/by-name/aw/aws-checksums/package.nix
index 1b7d8fb34668..dd12a46bf91c 100644
--- a/pkgs/by-name/aw/aws-checksums/package.nix
+++ b/pkgs/by-name/aw/aws-checksums/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "awslabs";
     repo = "aws-checksums";
     rev = "v${version}";
-    sha256 = "sha256-dYDTDWZJJ0JlvkMfLS376uUt5QzSmbV0UNRC4aq35TY=";
+    hash = "sha256-dYDTDWZJJ0JlvkMfLS376uUt5QzSmbV0UNRC4aq35TY=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/by-name/aw/aws-crt-cpp/package.nix b/pkgs/by-name/aw/aws-crt-cpp/package.nix
index b8b35b095602..2bfbada8a22a 100644
--- a/pkgs/by-name/aw/aws-crt-cpp/package.nix
+++ b/pkgs/by-name/aw/aws-crt-cpp/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     owner = "awslabs";
     repo = "aws-crt-cpp";
     rev = "v${version}";
-    sha256 = "sha256-C8KWe5+CXujD8nN3gLkjaaMld15sat/ohwEKhyWELKI=";
+    hash = "sha256-C8KWe5+CXujD8nN3gLkjaaMld15sat/ohwEKhyWELKI=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/aw/aws-lambda-rie/package.nix b/pkgs/by-name/aw/aws-lambda-rie/package.nix
index a4c4b639a9f6..31fdf3a36f7a 100644
--- a/pkgs/by-name/aw/aws-lambda-rie/package.nix
+++ b/pkgs/by-name/aw/aws-lambda-rie/package.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
     owner = "aws";
     repo = "aws-lambda-runtime-interface-emulator";
     rev = "v${version}";
-    sha256 = "sha256-moOCuAq6eliNutP5oZGC33VJZXkuGCEKLdMqIwC+Bo4=";
+    hash = "sha256-moOCuAq6eliNutP5oZGC33VJZXkuGCEKLdMqIwC+Bo4=";
   };
 
   vendorHash = "sha256-+tgB9Z39Oq43PZoF85DG1Z/CGeoXXTKAML7Z6DZ1XvM=";
diff --git a/pkgs/by-name/aw/aws-rotate-key/package.nix b/pkgs/by-name/aw/aws-rotate-key/package.nix
index b75901f3b0dc..450252c46635 100644
--- a/pkgs/by-name/aw/aws-rotate-key/package.nix
+++ b/pkgs/by-name/aw/aws-rotate-key/package.nix
@@ -14,7 +14,7 @@ buildGoModule rec {
     owner = "Fullscreen";
     repo = "aws-rotate-key";
     rev = "v${version}";
-    sha256 = "sha256-fYpgHHOw0k/8WLGhq+uVOvoF4Wff6wzTXuN8r4D+TmU=";
+    hash = "sha256-fYpgHHOw0k/8WLGhq+uVOvoF4Wff6wzTXuN8r4D+TmU=";
   };
 
   vendorHash = "sha256-gXtTd7lU9m9rO1w7Fx8o/s45j63h6GtUZrjOzFI4Q/o=";
diff --git a/pkgs/by-name/aw/aws-sso-creds/package.nix b/pkgs/by-name/aw/aws-sso-creds/package.nix
index e5a431a7c5bc..5b7f8ac20157 100644
--- a/pkgs/by-name/aw/aws-sso-creds/package.nix
+++ b/pkgs/by-name/aw/aws-sso-creds/package.nix
@@ -13,7 +13,7 @@ buildGoModule rec {
     owner = "jaxxstorm";
     repo = "aws-sso-creds";
     rev = "v${version}";
-    sha256 = "sha256-QYE+HvvBEWPxopVP8QMqb4lNRyAtVDewuiWzja9XdM4=";
+    hash = "sha256-QYE+HvvBEWPxopVP8QMqb4lNRyAtVDewuiWzja9XdM4=";
   };
   vendorHash = "sha256-2EDpyw7Mqhvc0i6+UjWfNlvndRYJDaezRkOy9PBeD1Y=";
 
diff --git a/pkgs/by-name/aw/awslogs/package.nix b/pkgs/by-name/aw/awslogs/package.nix
index 173e59944b61..81b644ab51a8 100644
--- a/pkgs/by-name/aw/awslogs/package.nix
+++ b/pkgs/by-name/aw/awslogs/package.nix
@@ -13,7 +13,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "jorgebastida";
     repo = "awslogs";
     rev = version;
-    sha256 = "sha256-o6xZqwlqAy01P+TZ0rB5rpEddWNUBzzHp7/cycpcwes=";
+    hash = "sha256-o6xZqwlqAy01P+TZ0rB5rpEddWNUBzzHp7/cycpcwes=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
diff --git a/pkgs/by-name/aw/awsls/package.nix b/pkgs/by-name/aw/awsls/package.nix
index aafdfdd850ef..2f92b4275c6d 100644
--- a/pkgs/by-name/aw/awsls/package.nix
+++ b/pkgs/by-name/aw/awsls/package.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
     owner = "jckuester";
     repo = "awsls";
     rev = "v${version}";
-    sha256 = "sha256-iy9tohmVUtNXYVfe6pZ+pbbLlcK6Fu1GgzTWMD+3xP0=";
+    hash = "sha256-iy9tohmVUtNXYVfe6pZ+pbbLlcK6Fu1GgzTWMD+3xP0=";
   };
 
   vendorHash = "sha256-ZyMO+KCqoePF6MqHFt8X4tZR4nBhuSPgJDrX+emM6jc=";
diff --git a/pkgs/by-name/aw/awsrm/package.nix b/pkgs/by-name/aw/awsrm/package.nix
index cb415a3182a9..9832e44ef382 100644
--- a/pkgs/by-name/aw/awsrm/package.nix
+++ b/pkgs/by-name/aw/awsrm/package.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
     owner = "jckuester";
     repo = "awsrm";
     rev = "v${version}";
-    sha256 = "sha256-KAujqYDtZbCBRO5WK9b9mxqe84ZllbBoO2tLnDH/bdo=";
+    hash = "sha256-KAujqYDtZbCBRO5WK9b9mxqe84ZllbBoO2tLnDH/bdo=";
   };
 
   vendorHash = "sha256-CldEAeiFH7gdFNLbIe/oTzs8Pdnde7EqLr7vP7SMDGU=";
diff --git a/pkgs/by-name/aw/awstats/package.nix b/pkgs/by-name/aw/awstats/package.nix
index 2bc8b3cfea45..054b1a6ef9b9 100644
--- a/pkgs/by-name/aw/awstats/package.nix
+++ b/pkgs/by-name/aw/awstats/package.nix
@@ -11,7 +11,7 @@ perlPackages.buildPerlPackage rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/awstats/${pname}-${version}.tar.gz";
-    sha256 = "sha256-YVF47TE9NDFfFaUi2xpdEsqcOV43hbsGKAq/+V2aBUY=";
+    hash = "sha256-YVF47TE9NDFfFaUi2xpdEsqcOV43hbsGKAq/+V2aBUY=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/aw/awsweeper/package.nix b/pkgs/by-name/aw/awsweeper/package.nix
index 954f8e7d9456..4d8d636c5ea5 100644
--- a/pkgs/by-name/aw/awsweeper/package.nix
+++ b/pkgs/by-name/aw/awsweeper/package.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
     owner = "jckuester";
     repo = "awsweeper";
     rev = "v${version}";
-    sha256 = "sha256-5D/4Z8ADlA+4+2EINmP5OfX5exzhfbq2TydPRlJDA6Y=";
+    hash = "sha256-5D/4Z8ADlA+4+2EINmP5OfX5exzhfbq2TydPRlJDA6Y=";
   };
 
   vendorHash = "sha256-jzK56x5mzQkD3tSs6X0Z2Zn1OLXFHgWHz0YLZ3m3NS4=";
diff --git a/pkgs/by-name/ay/ayatana-ido/package.nix b/pkgs/by-name/ay/ayatana-ido/package.nix
index 6d50bbecd4f4..d88516217d25 100644
--- a/pkgs/by-name/ay/ayatana-ido/package.nix
+++ b/pkgs/by-name/ay/ayatana-ido/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "AyatanaIndicators";
     repo = "ayatana-ido";
     rev = version;
-    sha256 = "sha256-KeErrT2umMaIVfLDr4CcQCmFrMb8/h6pNYbunuC/JtI=";
+    hash = "sha256-KeErrT2umMaIVfLDr4CcQCmFrMb8/h6pNYbunuC/JtI=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ih/ihp-new/package.nix b/pkgs/by-name/ih/ihp-new/package.nix
index 1d2914f4af7d..d4661296342a 100644
--- a/pkgs/by-name/ih/ihp-new/package.nix
+++ b/pkgs/by-name/ih/ihp-new/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     owner = "digitallyinduced";
     repo = "ihp";
     rev = "v${version}";
-    sha256 = "sha256-DmaIr9kF+TG24wVNPVufxC74TYMCLziLYS9hCZHBDTc=";
+    hash = "sha256-DmaIr9kF+TG24wVNPVufxC74TYMCLziLYS9hCZHBDTc=";
   };
 
   dontConfigure = true;
diff --git a/pkgs/by-name/sn/snabb/package.nix b/pkgs/by-name/sn/snabb/package.nix
index 2adae8cc4dd8..342fb4cdd889 100644
--- a/pkgs/by-name/sn/snabb/package.nix
+++ b/pkgs/by-name/sn/snabb/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "snabbco";
     repo = "snabb";
     rev = "v${version}";
-    sha256 = "sha256-2ULkzNeyEkXFdd8BUEcY5wZswh8Z4s4ONqSQbeWK2Qs=";
+    hash = "sha256-2ULkzNeyEkXFdd8BUEcY5wZswh8Z4s4ONqSQbeWK2Qs=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/sn/snapper/package.nix b/pkgs/by-name/sn/snapper/package.nix
index 4288805cf4db..5669e43c8be7 100644
--- a/pkgs/by-name/sn/snapper/package.nix
+++ b/pkgs/by-name/sn/snapper/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     owner = "openSUSE";
     repo = "snapper";
     rev = "v${version}";
-    sha256 = "sha256-SHwF9FMfrrf2IXrGjT/lTI8rDltVkRXkAQ9MpeNVeWw=";
+    hash = "sha256-SHwF9FMfrrf2IXrGjT/lTI8rDltVkRXkAQ9MpeNVeWw=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/sn/snappymail/package.nix b/pkgs/by-name/sn/snappymail/package.nix
index d53ffe1017b2..aa3049c2c4af 100644
--- a/pkgs/by-name/sn/snappymail/package.nix
+++ b/pkgs/by-name/sn/snappymail/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/the-djmaze/snappymail/releases/download/v${version}/snappymail-${version}.tar.gz";
-    sha256 = "sha256-cfHYqQZcyc993QZPXEfMeyVctw5qVnE2R/xz1LeeM+w=";
+    hash = "sha256-cfHYqQZcyc993QZPXEfMeyVctw5qVnE2R/xz1LeeM+w=";
   };
 
   sourceRoot = "snappymail";
diff --git a/pkgs/by-name/sn/snarkos/package.nix b/pkgs/by-name/sn/snarkos/package.nix
index 757aa286401c..78ba66d83426 100644
--- a/pkgs/by-name/sn/snarkos/package.nix
+++ b/pkgs/by-name/sn/snarkos/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage rec {
     owner = "AleoHQ";
     repo = "snarkOS";
     rev = "v${version}";
-    sha256 = "sha256-+z9dgg5HdR+Gomug03gI1zdCU6t4SBHkl1Pxoq69wrc=";
+    hash = "sha256-+z9dgg5HdR+Gomug03gI1zdCU6t4SBHkl1Pxoq69wrc=";
   };
 
   cargoHash = "sha256-riUOxmuXDP5+BPSPu5+cLBP43bZxAqvVG/k5kvThSAs=";
diff --git a/pkgs/by-name/sn/snet/package.nix b/pkgs/by-name/sn/snet/package.nix
index 6b58ee56338b..73053b8b074c 100644
--- a/pkgs/by-name/sn/snet/package.nix
+++ b/pkgs/by-name/sn/snet/package.nix
@@ -12,7 +12,7 @@ buildGoModule {
     owner = "monsterxx03";
     repo = "snet";
     rev = "89089b55277ce3e21e2ed79a9d307f2ecc62c6db";
-    sha256 = "sha256-lTbygQRABv+Dp4i7nDgXYqi4pwU2rtLNfpgtBgsq+7Y=";
+    hash = "sha256-lTbygQRABv+Dp4i7nDgXYqi4pwU2rtLNfpgtBgsq+7Y=";
   };
 
   vendorHash = "sha256-dubmCLeD8Fwe1msfLN+5WzdbFkfTRnZDU3F49gjWTS4=";
diff --git a/pkgs/by-name/sn/sngrep/package.nix b/pkgs/by-name/sn/sngrep/package.nix
index 44639ea1d8e5..a48a5648d990 100644
--- a/pkgs/by-name/sn/sngrep/package.nix
+++ b/pkgs/by-name/sn/sngrep/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "irontec";
     repo = "sngrep";
     rev = "v${version}";
-    sha256 = "sha256-nvuT//FWJAa6DzmjBsBW9s2p1M+6Zs4cVmpK4dVemnE=";
+    hash = "sha256-nvuT//FWJAa6DzmjBsBW9s2p1M+6Zs4cVmpK4dVemnE=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/sn/snipes/package.nix b/pkgs/by-name/sn/snipes/package.nix
index 6b927ac17e24..63d5fcb9f36e 100644
--- a/pkgs/by-name/sn/snipes/package.nix
+++ b/pkgs/by-name/sn/snipes/package.nix
@@ -10,7 +10,7 @@
 let
   font = fetchurl {
     url = "http://kingbird.myphotos.cc/ee22d44076adb8a34d8e20df4be3730a/SnipesConsole.ttf";
-    sha256 = "06n8gq18js0bv4svx84ljzhs9zmi81wy0zqcqj3b4g0rsrkr20a7";
+    sha256 = "sha256-RwGRZ9YZPLKGxAx/4HlAsf6k4ZeUoL412QtoiQJ+yBo=";
   };
 
 in
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
     owner = "Davidebyzero";
     repo = "Snipes";
     rev = "caa2ce036a9f6461ccdb7ef8306edbd126dd4081";
-    sha256 = "sha256-iIoh5odCziX1cKs5qf4hJdXpUhy9kdht0YMLLfhvKZA=";
+    hash = "sha256-iIoh5odCziX1cKs5qf4hJdXpUhy9kdht0YMLLfhvKZA=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/sn/sniproxy/package.nix b/pkgs/by-name/sn/sniproxy/package.nix
index 0dd200f690d5..a4852a5b2d9d 100644
--- a/pkgs/by-name/sn/sniproxy/package.nix
+++ b/pkgs/by-name/sn/sniproxy/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     owner = "dlundquist";
     repo = "sniproxy";
     rev = version;
-    sha256 = "sha256-htM9CrzaGnn1dnsWQ+0V6N65Og7rsFob3BlSc4UGfFU=";
+    hash = "sha256-htM9CrzaGnn1dnsWQ+0V6N65Og7rsFob3BlSc4UGfFU=";
   };
 
   patches = [
diff --git a/pkgs/by-name/sn/snixembed/package.nix b/pkgs/by-name/sn/snixembed/package.nix
index 44b5b144ff6a..c6934c94dabc 100644
--- a/pkgs/by-name/sn/snixembed/package.nix
+++ b/pkgs/by-name/sn/snixembed/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "~steef";
     repo = "snixembed";
     rev = version;
-    sha256 = "sha256-co32Xlklg6KVyi+xEoDJ6TeN28V+wCSx73phwnl/05E=";
+    hash = "sha256-co32Xlklg6KVyi+xEoDJ6TeN28V+wCSx73phwnl/05E=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/sn/snmpcheck/package.nix b/pkgs/by-name/sn/snmpcheck/package.nix
index c02787b68f0f..2ac17e044c76 100644
--- a/pkgs/by-name/sn/snmpcheck/package.nix
+++ b/pkgs/by-name/sn/snmpcheck/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   version = "1.9";
   src = fetchurl {
     url = "http://www.nothink.org/codes/snmpcheck/snmpcheck-${version}.rb";
-    sha256 = "sha256-9xkLqbgxU1uykx+M9QsbPAH8OI/Cqn9uw6ALe23Lbq0=";
+    hash = "sha256-9xkLqbgxU1uykx+M9QsbPAH8OI/Cqn9uw6ALe23Lbq0=";
     executable = true;
   };
 
diff --git a/pkgs/by-name/sn/snooze/package.nix b/pkgs/by-name/sn/snooze/package.nix
index d57f48e36a0e..fb34899bc5c2 100644
--- a/pkgs/by-name/sn/snooze/package.nix
+++ b/pkgs/by-name/sn/snooze/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     owner = "leahneukirchen";
     repo = "snooze";
     rev = "v${version}";
-    sha256 = "sha256-K77axli/mapUr3yxpmUfFq4iWwgRmEVUlP6+/0Iezwo=";
+    hash = "sha256-K77axli/mapUr3yxpmUfFq4iWwgRmEVUlP6+/0Iezwo=";
   };
   makeFlags = [
     "DESTDIR=$(out)"
diff --git a/pkgs/by-name/sn/snowcat/package.nix b/pkgs/by-name/sn/snowcat/package.nix
index 91015235981b..bc6d4802ca58 100644
--- a/pkgs/by-name/sn/snowcat/package.nix
+++ b/pkgs/by-name/sn/snowcat/package.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
     owner = "praetorian-inc";
     repo = "snowcat";
     rev = "v${version}";
-    sha256 = "sha256-EulQYGOMIh952e4Xp13hT/HMW3qP1QXYtt5PEej1VTY=";
+    hash = "sha256-EulQYGOMIh952e4Xp13hT/HMW3qP1QXYtt5PEej1VTY=";
   };
   vendorHash = "sha256-D6ipwGMxT0B3uYUzg6Oo2TYnsOVBY0mYO5lC7vtVPc0=";
 
diff --git a/pkgs/by-name/sn/snowflake/package.nix b/pkgs/by-name/sn/snowflake/package.nix
index f3633fa347a3..f4b723ffc928 100644
--- a/pkgs/by-name/sn/snowflake/package.nix
+++ b/pkgs/by-name/sn/snowflake/package.nix
@@ -14,7 +14,7 @@ buildGoModule rec {
     owner = "anti-censorship/pluggable-transports";
     repo = "snowflake";
     rev = "v${version}";
-    sha256 = "sha256-VfKiY5XCUnhsWoSfMeYQ5rxxXmAtWzD94o4EvhDCwDM=";
+    hash = "sha256-VfKiY5XCUnhsWoSfMeYQ5rxxXmAtWzD94o4EvhDCwDM=";
   };
 
   vendorHash = "sha256-vopRE4B4WhncUdBfmBTzRbZzCU20vsHoNCYcPG4BGc0=";
diff --git a/pkgs/by-name/sn/snowsql/package.nix b/pkgs/by-name/sn/snowsql/package.nix
index 46a84bacf27c..f7913dcc85ce 100644
--- a/pkgs/by-name/sn/snowsql/package.nix
+++ b/pkgs/by-name/sn/snowsql/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${lib.versions.majorMinor version}/linux_x86_64/snowflake-snowsql-${version}-1.x86_64.rpm";
-    sha256 = "sha256-BedOcd3ZllzMSZ6hjs1BG0o9TEg3aJKtLzutOE3nI1s=";
+    hash = "sha256-BedOcd3ZllzMSZ6hjs1BG0o9TEg3aJKtLzutOE3nI1s=";
   };
 
   nativeBuildInputs = [
