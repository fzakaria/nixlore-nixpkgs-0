From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fix various descriptions to conform to style guide
Date: Mon, 21 Jul 2025 07:56:38 +0000
Message-ID: <427088.patch.690e6a2074ba@nixpkgs.nixlore.dev>
In-Reply-To: <427088@nixpkgs.nixlore.dev>
References: <427088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427088/commits/690e6a2074ba4a7c324323e63a3f1f686f838665
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Articles at beginning of sentence
- Package names at beginning of sentence
- Final punctuation
- Capitalization
---
 pkgs/applications/audio/padthv1/default.nix                   | 2 +-
 pkgs/applications/audio/puredata/default.nix                  | 2 +-
 pkgs/applications/editors/leo-editor/default.nix              | 2 +-
 pkgs/applications/editors/your-editor/default.nix             | 2 +-
 pkgs/applications/misc/inochi2d/default.nix                   | 4 ++--
 pkgs/applications/misc/kiwix/tools.nix                        | 2 +-
 pkgs/applications/misc/mwic/default.nix                       | 2 +-
 pkgs/applications/misc/slstatus/default.nix                   | 2 +-
 pkgs/applications/networking/cluster/rke2/builder.nix         | 2 +-
 pkgs/applications/networking/firehol/iprange.nix              | 2 +-
 .../networking/instant-messengers/jackline/default.nix        | 2 +-
 pkgs/applications/science/biology/nest/default.nix            | 2 +-
 .../science/electronics/nanovna-saver/default.nix             | 2 +-
 pkgs/applications/science/math/labplot/default.nix            | 2 +-
 pkgs/applications/science/misc/colmap/default.nix             | 2 +-
 pkgs/applications/terminal-emulators/rxvt-unicode/default.nix | 2 +-
 .../applications/version-management/gitlab-triage/default.nix | 2 +-
 pkgs/applications/video/kodi/addons/defusedxml/default.nix    | 2 +-
 pkgs/applications/window-managers/i3/lock-fancy.nix           | 2 +-
 pkgs/by-name/_9/_9base/package.nix                            | 2 +-
 pkgs/by-name/ab/ablog/package.nix                             | 2 +-
 pkgs/by-name/ad/adif-multitool/package.nix                    | 2 +-
 pkgs/by-name/ad/adms/package.nix                              | 2 +-
 pkgs/by-name/ae/aeolus-stops/package.nix                      | 2 +-
 pkgs/by-name/ag/agola/package.nix                             | 2 +-
 pkgs/by-name/ai/aiac/package.nix                              | 2 +-
 pkgs/by-name/al/allure/package.nix                            | 2 +-
 pkgs/by-name/al/almo/package.nix                              | 2 +-
 pkgs/by-name/al/alsa-lib-with-plugins/package.nix             | 2 +-
 pkgs/by-name/an/antimatter-dimensions/package.nix             | 2 +-
 pkgs/by-name/an/antonio-font/package.nix                      | 2 +-
 pkgs/by-name/an/anyk/package.nix                              | 2 +-
 pkgs/by-name/ap/applgrid/package.nix                          | 2 +-
 pkgs/by-name/ar/artisan/package.nix                           | 2 +-
 pkgs/by-name/as/asciiquarium/package.nix                      | 2 +-
 pkgs/by-name/au/auto-epp/package.nix                          | 2 +-
 pkgs/by-name/au/autoraise/package.nix                         | 2 +-
 pkgs/by-name/ba/bazel-kazel/package.nix                       | 2 +-
 pkgs/by-name/bd/bdt/package.nix                               | 2 +-
 pkgs/by-name/be/beebeep/package.nix                           | 2 +-
 pkgs/by-name/be/beeper-bridge-manager/package.nix             | 2 +-
 pkgs/by-name/be/bend/package.nix                              | 2 +-
 pkgs/by-name/be/betterlockscreen/package.nix                  | 2 +-
 pkgs/by-name/bi/bigquery-emulator/package.nix                 | 2 +-
 pkgs/by-name/bi/bindle/package.nix                            | 2 +-
 pkgs/by-name/bl/blackfire/package.nix                         | 2 +-
 pkgs/by-name/bl/blaze/package.nix                             | 2 +-
 pkgs/by-name/bl/blobby/package.nix                            | 2 +-
 pkgs/by-name/bl/bluesnooze/package.nix                        | 2 +-
 pkgs/by-name/bu/burp/package.nix                              | 2 +-
 50 files changed, 51 insertions(+), 51 deletions(-)

diff --git a/pkgs/applications/audio/padthv1/default.nix b/pkgs/applications/audio/padthv1/default.nix
index ce5901df0e49..754bb91b39ec 100644
--- a/pkgs/applications/audio/padthv1/default.nix
+++ b/pkgs/applications/audio/padthv1/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    description = "polyphonic additive synthesizer";
+    description = "Polyphonic additive synthesizer";
     mainProgram = "padthv1_jack";
     homepage = "http://padthv1.sourceforge.net/";
     license = lib.licenses.gpl2Plus;
diff --git a/pkgs/applications/audio/puredata/default.nix b/pkgs/applications/audio/puredata/default.nix
index 7df504767cdb..432f859c5bec 100644
--- a/pkgs/applications/audio/puredata/default.nix
+++ b/pkgs/applications/audio/puredata/default.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = ''A real-time graphical programming environment for audio, video, and graphical processing'';
+    description = ''Real-time graphical programming environment for audio, video, and graphical processing'';
     homepage = "http://puredata.info";
     license = licenses.bsd3;
     platforms = platforms.linux ++ platforms.darwin;
diff --git a/pkgs/applications/editors/leo-editor/default.nix b/pkgs/applications/editors/leo-editor/default.nix
index d5c9148304a9..51ca0eda2f00 100644
--- a/pkgs/applications/editors/leo-editor/default.nix
+++ b/pkgs/applications/editors/leo-editor/default.nix
@@ -100,7 +100,7 @@ mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://leo-editor.github.io/leo-editor/";
-    description = "A powerful folding editor";
+    description = "Powerful folding editor";
     longDescription = "Leo is a PIM, IDE and outliner that accelerates the work flow of programmers, authors and web designers.";
     license = licenses.mit;
     maintainers = with maintainers; [
diff --git a/pkgs/applications/editors/your-editor/default.nix b/pkgs/applications/editors/your-editor/default.nix
index 6769ede91831..01a2b5475243 100644
--- a/pkgs/applications/editors/your-editor/default.nix
+++ b/pkgs/applications/editors/your-editor/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    description = "Your-editor (yed) is a small and simple terminal editor core that is meant to be extended through a powerful plugin architecture";
+    description = "Small and simple terminal editor core that is meant to be extended through a powerful plugin architecture";
     homepage = "https://your-editor.org/";
     changelog = "https://github.com/your-editor/yed/blob/${version}/CHANGELOG.md";
     license = with lib.licenses; [ mit ];
diff --git a/pkgs/applications/misc/inochi2d/default.nix b/pkgs/applications/misc/inochi2d/default.nix
index 9e30a883d668..d66c4b5035a6 100644
--- a/pkgs/applications/misc/inochi2d/default.nix
+++ b/pkgs/applications/misc/inochi2d/default.nix
@@ -46,7 +46,7 @@ in
       # darwin has slightly different build steps
       broken = stdenv.hostPlatform.isDarwin;
       changelog = "https://github.com/Inochi2D/inochi-creator/releases/tag/${src.rev}";
-      description = "An open source editor for the Inochi2D puppet format";
+      description = "Open source editor for the Inochi2D puppet format";
     };
   };
 
@@ -80,7 +80,7 @@ in
       # darwin has slightly different build steps
       broken = stdenv.hostPlatform.isDarwin;
       changelog = "https://github.com/Inochi2D/inochi-session/releases/tag/${src.rev}";
-      description = "An application that allows streaming with Inochi2D puppets";
+      description = "Application that allows streaming with Inochi2D puppets";
     };
   };
 }
diff --git a/pkgs/applications/misc/kiwix/tools.nix b/pkgs/applications/misc/kiwix/tools.nix
index 244aec6bd526..a58416329742 100644
--- a/pkgs/applications/misc/kiwix/tools.nix
+++ b/pkgs/applications/misc/kiwix/tools.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = gitUpdater { };
 
   meta = with lib; {
-    description = "Command line Kiwix tools: kiwix-serve, kiwix-manage, ..";
+    description = "Command line Kiwix tools";
     homepage = "https://kiwix.org";
     changelog = "https://github.com/kiwix/kiwix-tools/releases/tag/${finalAttrs.version}";
     license = licenses.gpl3Plus;
diff --git a/pkgs/applications/misc/mwic/default.nix b/pkgs/applications/misc/mwic/default.nix
index 045c8cdfeab3..46f4d14c8efc 100644
--- a/pkgs/applications/misc/mwic/default.nix
+++ b/pkgs/applications/misc/mwic/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "http://jwilk.net/software/mwic";
-    description = "spell-checker that groups possible misspellings and shows them in their contexts";
+    description = "Spell-checker that groups possible misspellings and shows them in their contexts";
     mainProgram = "mwic";
     license = licenses.mit;
     maintainers = with maintainers; [ matthiasbeyer ];
diff --git a/pkgs/applications/misc/slstatus/default.nix b/pkgs/applications/misc/slstatus/default.nix
index 503c4292713c..a439aad37b31 100644
--- a/pkgs/applications/misc/slstatus/default.nix
+++ b/pkgs/applications/misc/slstatus/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://tools.suckless.org/slstatus/";
-    description = "status monitor for window managers that use WM_NAME like dwm";
+    description = "Status monitor for window managers that use WM_NAME like dwm";
     license = licenses.isc;
     maintainers = with maintainers; [
       oxzi
diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
index 605cfcc6b2a3..bd8795f6ccaa 100644
--- a/pkgs/applications/networking/cluster/rke2/builder.nix
+++ b/pkgs/applications/networking/cluster/rke2/builder.nix
@@ -152,7 +152,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/rancher/rke2";
-    description = "RKE2, also known as RKE Government, is Rancher's next-generation Kubernetes distribution";
+    description = "Rancher's next-generation Kubernetes distribution, also known as RKE Government";
     changelog = "https://github.com/rancher/rke2/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/applications/networking/firehol/iprange.nix b/pkgs/applications/networking/firehol/iprange.nix
index 63157c65aa33..8d73c99a4d87 100644
--- a/pkgs/applications/networking/firehol/iprange.nix
+++ b/pkgs/applications/networking/firehol/iprange.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    description = "manage IP ranges";
+    description = "Manage IP ranges";
     mainProgram = "iprange";
     homepage = "https://github.com/firehol/iprange";
     license = licenses.gpl2;
diff --git a/pkgs/applications/networking/instant-messengers/jackline/default.nix b/pkgs/applications/networking/instant-messengers/jackline/default.nix
index 70c6607158cc..04c8350f47fe 100644
--- a/pkgs/applications/networking/instant-messengers/jackline/default.nix
+++ b/pkgs/applications/networking/instant-messengers/jackline/default.nix
@@ -50,7 +50,7 @@ buildDunePackage {
 
   meta = with lib; {
     homepage = "https://github.com/hannesm/jackline";
-    description = "minimalistic secure XMPP client in OCaml";
+    description = "Minimalistic secure XMPP client in OCaml";
     mainProgram = "jackline";
     license = licenses.bsd2;
     maintainers = with maintainers; [ sternenseemann ];
diff --git a/pkgs/applications/science/biology/nest/default.nix b/pkgs/applications/science/biology/nest/default.nix
index 1c5d40629cf6..d386a374c46e 100644
--- a/pkgs/applications/science/biology/nest/default.nix
+++ b/pkgs/applications/science/biology/nest/default.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = {
-    description = "NEST is a command line tool for simulating neural networks";
+    description = "Command line tool for simulating neural networks";
     homepage = "https://www.nest-simulator.org/";
     changelog = "https://github.com/nest/nest-simulator/releases/tag/v${version}";
     license = lib.licenses.gpl2Plus;
diff --git a/pkgs/applications/science/electronics/nanovna-saver/default.nix b/pkgs/applications/science/electronics/nanovna-saver/default.nix
index ec8ea13a192a..eaadc55bb0e2 100644
--- a/pkgs/applications/science/electronics/nanovna-saver/default.nix
+++ b/pkgs/applications/science/electronics/nanovna-saver/default.nix
@@ -66,7 +66,7 @@ python3.pkgs.buildPythonApplication rec {
 
   meta = with lib; {
     homepage = "https://github.com/NanoVNA-Saver/nanovna-saver";
-    description = "A tool for reading, displaying and saving data from the NanoVNA";
+    description = "Tool for reading, displaying and saving data from the NanoVNA";
     mainProgram = "NanoVNASaver";
     longDescription = ''
       A multiplatform tool to save Touchstone files from the NanoVNA, sweep
diff --git a/pkgs/applications/science/math/labplot/default.nix b/pkgs/applications/science/math/labplot/default.nix
index 7b1a54e46666..a998b1c26016 100644
--- a/pkgs/applications/science/math/labplot/default.nix
+++ b/pkgs/applications/science/math/labplot/default.nix
@@ -107,7 +107,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    description = "LabPlot is a FREE, open source and cross-platform Data Visualization and Analysis software accessible to everyone";
+    description = "Free, open source and cross-platform data visualization and analysis software accessible to everyone";
     homepage = "https://labplot.kde.org";
     license = with licenses; [
       asl20
diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
index 39c5798ff096..96625c2beeca 100644
--- a/pkgs/applications/science/misc/colmap/default.nix
+++ b/pkgs/applications/science/misc/colmap/default.nix
@@ -81,7 +81,7 @@ stdenv'.mkDerivation rec {
     ];
 
   meta = with lib; {
-    description = "COLMAP - Structure-From-Motion and Multi-View Stereo pipeline";
+    description = "Structure-From-Motion and Multi-View Stereo pipeline";
     longDescription = ''
       COLMAP is a general-purpose Structure-from-Motion (SfM) and Multi-View Stereo (MVS) pipeline
       with a graphical and command-line interface.
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
index e732da52817c..ee21013ecae0 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
@@ -26,7 +26,7 @@
 let
   pname = "rxvt-unicode";
   version = "9.31";
-  description = "A clone of the well-known terminal emulator rxvt";
+  description = "Clone of the well-known terminal emulator rxvt";
 
   desktopItem = makeDesktopItem {
     name = pname;
diff --git a/pkgs/applications/version-management/gitlab-triage/default.nix b/pkgs/applications/version-management/gitlab-triage/default.nix
index e75a3b9d53f2..8fdb4c1d773d 100644
--- a/pkgs/applications/version-management/gitlab-triage/default.nix
+++ b/pkgs/applications/version-management/gitlab-triage/default.nix
@@ -12,7 +12,7 @@ bundlerApp {
   passthru.updateScript = bundlerUpdateScript "gitlab-triage";
 
   meta = with lib; {
-    description = "GitLab's issues and merge requests triage, automated!";
+    description = "GitLab's issues and merge requests triage, automated";
     homepage = "https://gitlab.com/gitlab-org/ruby/gems/gitlab-triage";
     license = licenses.mit;
     maintainers = [ ];
diff --git a/pkgs/applications/video/kodi/addons/defusedxml/default.nix b/pkgs/applications/video/kodi/addons/defusedxml/default.nix
index 4f4109868a95..3a9ae800dc0d 100644
--- a/pkgs/applications/video/kodi/addons/defusedxml/default.nix
+++ b/pkgs/applications/video/kodi/addons/defusedxml/default.nix
@@ -25,7 +25,7 @@ buildKodiAddon rec {
 
   meta = with lib; {
     homepage = "https://github.com/tiran/defusedxml";
-    description = "defusing XML bombs and other exploits";
+    description = "Defusing XML bombs and other exploits";
     license = licenses.psfl;
     teams = [ teams.kodi ];
   };
diff --git a/pkgs/applications/window-managers/i3/lock-fancy.nix b/pkgs/applications/window-managers/i3/lock-fancy.nix
index dd64a987ed39..768f067397bd 100644
--- a/pkgs/applications/window-managers/i3/lock-fancy.nix
+++ b/pkgs/applications/window-managers/i3/lock-fancy.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    description = "i3lock is a bash script that takes a screenshot of the desktop, blurs the background and adds a lock icon and text";
+    description = "A bash script that takes a screenshot of the desktop, blurs the background and adds a lock icon and text";
     homepage = "https://github.com/meskarune/i3lock-fancy";
     maintainers = [ maintainers.reedrw ];
     mainProgram = "i3lock-fancy";
diff --git a/pkgs/by-name/_9/_9base/package.nix b/pkgs/by-name/_9/_9base/package.nix
index cc2410ed3cdb..4153315e04e3 100644
--- a/pkgs/by-name/_9/_9base/package.nix
+++ b/pkgs/by-name/_9/_9base/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = "https://tools.suckless.org/9base/";
-    description = "9base is a port of various original Plan 9 tools for Unix, based on plan9port";
+    description = "Port of various original Plan 9 tools for Unix, based on plan9port";
     longDescription = ''
       9base is a port of various original Plan 9 tools for Unix, based on plan9port.
       It also contains the Plan 9 libc, libbio, libregexp, libfmt and libutf.
diff --git a/pkgs/by-name/ab/ablog/package.nix b/pkgs/by-name/ab/ablog/package.nix
index 624519d60a04..0de007d45673 100644
--- a/pkgs/by-name/ab/ablog/package.nix
+++ b/pkgs/by-name/ab/ablog/package.nix
@@ -52,7 +52,7 @@ python3Packages.buildPythonApplication rec {
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
-    description = "ABlog for blogging with Sphinx";
+    description = "Sphinx extension that converts any documentation or personal website project into a full-fledged blog";
     mainProgram = "ablog";
     homepage = "https://ablog.readthedocs.io/en/latest/";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/ad/adif-multitool/package.nix b/pkgs/by-name/ad/adif-multitool/package.nix
index e9dcc76b0675..b2e8b0d65924 100644
--- a/pkgs/by-name/ad/adif-multitool/package.nix
+++ b/pkgs/by-name/ad/adif-multitool/package.nix
@@ -17,7 +17,7 @@ buildGoModule rec {
   };
 
   meta = with lib; {
-    description = "Command-line program for working with ham logfiles.";
+    description = "Command-line program for working with ham logfiles";
     homepage = "https://github.com/flwyd/adif-multitool";
     license = licenses.asl20;
     maintainers = with maintainers; [ mafo ];
diff --git a/pkgs/by-name/ad/adms/package.nix b/pkgs/by-name/ad/adms/package.nix
index 2602b900e244..97df479bd0bb 100644
--- a/pkgs/by-name/ad/adms/package.nix
+++ b/pkgs/by-name/ad/adms/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--enable-maintainer-mode" ];
 
   meta = {
-    description = "automatic device model synthesizer";
+    description = "Automatic device model synthesizer";
     homepage = "https://github.com/Qucs/adms";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ disassembler ];
diff --git a/pkgs/by-name/ae/aeolus-stops/package.nix b/pkgs/by-name/ae/aeolus-stops/package.nix
index c4ba2f341231..ad53cee02e76 100644
--- a/pkgs/by-name/ae/aeolus-stops/package.nix
+++ b/pkgs/by-name/ae/aeolus-stops/package.nix
@@ -28,7 +28,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "aeolus synthesizer instrument definitions";
+    description = "Aeolus synthesizer instrument definitions";
     homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/aeolus/index.html";
     license = licenses.lgpl3;
     platforms = platforms.linux;
diff --git a/pkgs/by-name/ag/agola/package.nix b/pkgs/by-name/ag/agola/package.nix
index d7745fd80f51..a34500fa7e3f 100644
--- a/pkgs/by-name/ag/agola/package.nix
+++ b/pkgs/by-name/ag/agola/package.nix
@@ -35,7 +35,7 @@ buildGoModule {
   doCheck = false;
 
   meta = with lib; {
-    description = "Agola: CI/CD Redefined";
+    description = "CI/CD Redefined";
     homepage = "https://agola.io";
     maintainers = with maintainers; [ happysalada ];
     license = licenses.mit;
diff --git a/pkgs/by-name/ai/aiac/package.nix b/pkgs/by-name/ai/aiac/package.nix
index 34767642b9cd..ffa316e45412 100644
--- a/pkgs/by-name/ai/aiac/package.nix
+++ b/pkgs/by-name/ai/aiac/package.nix
@@ -24,7 +24,7 @@ buildGoModule rec {
   ];
 
   meta = with lib; {
-    description = ''Artificial Intelligence Infrastructure-as-Code Generator.'';
+    description = ''Artificial Intelligence Infrastructure-as-Code Generator'';
     mainProgram = "aiac";
     homepage = "https://github.com/gofireflyio/aiac/";
     license = licenses.asl20;
diff --git a/pkgs/by-name/al/allure/package.nix b/pkgs/by-name/al/allure/package.nix
index 8220348a55c5..d3168ee1aed9 100644
--- a/pkgs/by-name/al/allure/package.nix
+++ b/pkgs/by-name/al/allure/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://allurereport.org/";
-    description = "Allure Report is a flexible, lightweight multi-language test reporting tool";
+    description = "Flexible, lightweight multi-language test reporting tool";
     longDescription = ''
       Allure Report is a flexible, lightweight multi-language test reporting
       tool providing clear graphical reports and allowing everyone involved
diff --git a/pkgs/by-name/al/almo/package.nix b/pkgs/by-name/al/almo/package.nix
index b9b9480d9ea1..818dec23a5ef 100644
--- a/pkgs/by-name/al/almo/package.nix
+++ b/pkgs/by-name/al/almo/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "ALMO is markdown parser and static site generator";
+    description = "Markdown parser and static site generator";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     homepage = "https://github.com/abap34/almo";
diff --git a/pkgs/by-name/al/alsa-lib-with-plugins/package.nix b/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
index b7e8f5f326b6..fb634fa5195e 100644
--- a/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
+++ b/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
@@ -16,7 +16,7 @@ in
 runCommand "${alsa-lib.pname}-${alsa-lib.version}"
   {
     meta = with lib; {
-      description = "wrapper to ease access to ALSA plugins";
+      description = "Wrapper to ease access to ALSA plugins";
       mainProgram = "aserver";
       platforms = platforms.linux;
       maintainers = with maintainers; [ gm6k ];
diff --git a/pkgs/by-name/an/antimatter-dimensions/package.nix b/pkgs/by-name/an/antimatter-dimensions/package.nix
index 13fec89df4df..1b32d06b5b7a 100644
--- a/pkgs/by-name/an/antimatter-dimensions/package.nix
+++ b/pkgs/by-name/an/antimatter-dimensions/package.nix
@@ -74,7 +74,7 @@ buildNpmPackage rec {
 
   meta = {
     homepage = "https://github.com/IvarK/AntimatterDimensionsSourceCode";
-    description = "Idle incremental game with multiple prestige layers.";
+    description = "Idle incremental game with multiple prestige layers";
     license = lib.licenses.mit;
     mainProgram = "antimatter-dimensions";
     maintainers = with lib.maintainers; [ amozeo ];
diff --git a/pkgs/by-name/an/antonio-font/package.nix b/pkgs/by-name/an/antonio-font/package.nix
index 1c15c06105ab..fb34f0e942a9 100644
--- a/pkgs/by-name/an/antonio-font/package.nix
+++ b/pkgs/by-name/an/antonio-font/package.nix
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation {
 
   meta = {
     homepage = "https://github.com/vernnobile/antonioFont";
-    description = "condensed, sans serif font for larger display, headline & banner use, based on Anton";
+    description = "Condensed, sans serif font for larger display, headline & banner use, based on Anton";
     longDescription = ''
       Antonio is a ‘refined’ version of the Anton Font. Anton is a single
       weight web font, designed specifically for larger display, headline and
diff --git a/pkgs/by-name/an/anyk/package.nix b/pkgs/by-name/an/anyk/package.nix
index 7120b96043fe..82c8dc8b8afe 100644
--- a/pkgs/by-name/an/anyk/package.nix
+++ b/pkgs/by-name/an/anyk/package.nix
@@ -136,7 +136,7 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    description = "Tool for filling forms for the Hungarian government,";
+    description = "Tool for filling forms for the Hungarian government";
     longDescription = ''
       Official tool for filling Hungarian government forms.
 
diff --git a/pkgs/by-name/ap/applgrid/package.nix b/pkgs/by-name/ap/applgrid/package.nix
index 66353890cda8..1eaba97039ec 100644
--- a/pkgs/by-name/ap/applgrid/package.nix
+++ b/pkgs/by-name/ap/applgrid/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "APPLgrid project provides a fast and flexible way to reproduce the results of full NLO calculations with any input parton distribution set in only a few milliseconds rather than the weeks normally required to gain adequate statistics";
+    description = "Fast and flexible way to reproduce the results of full NLO calculations with any input parton distribution set in only a few milliseconds rather than the weeks normally required to gain adequate statistics";
     license = licenses.gpl3;
     homepage = "http://applgrid.hepforge.org";
     platforms = platforms.unix;
diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
index 006eab6285b7..a0366a98acb4 100644
--- a/pkgs/by-name/ar/artisan/package.nix
+++ b/pkgs/by-name/ar/artisan/package.nix
@@ -30,7 +30,7 @@ appimageTools.wrapType2 {
   };
 
   meta = {
-    description = "visual scope for coffee roasters";
+    description = "Visual scope for coffee roasters";
     homepage = "https://artisan-scope.org/";
     changelog = "https://github.com/artisan-roaster-scope/artisan/releases/tag/v${version}";
     downloadPage = "https://github.com/artisan-roaster-scope/artisan/releases";
diff --git a/pkgs/by-name/as/asciiquarium/package.nix b/pkgs/by-name/as/asciiquarium/package.nix
index 229078c72041..54c4723e7cdf 100644
--- a/pkgs/by-name/as/asciiquarium/package.nix
+++ b/pkgs/by-name/as/asciiquarium/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    description = "Enjoy the mysteries of the sea from the safety of your own terminal!";
+    description = "Enjoy the mysteries of the sea from the safety of your own terminal";
     mainProgram = "asciiquarium";
     homepage = "https://robobunny.com/projects/asciiquarium/html/";
     license = licenses.gpl2;
diff --git a/pkgs/by-name/au/auto-epp/package.nix b/pkgs/by-name/au/auto-epp/package.nix
index 48655147f8e1..0fd79f325e39 100644
--- a/pkgs/by-name/au/auto-epp/package.nix
+++ b/pkgs/by-name/au/auto-epp/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     mainProgram = "auto-epp";
     homepage = "https://github.com/jothi-prasath/auto-epp";
-    description = "Auto-epp (energy performance preference) for AMD processors when amd_pstate=active";
+    description = "Energy performance preference tuner for AMD processors when amd_pstate=active";
     platforms = platforms.linux;
     license = licenses.mit;
     maintainers = [ maintainers.lamarios ];
diff --git a/pkgs/by-name/au/autoraise/package.nix b/pkgs/by-name/au/autoraise/package.nix
index 9f0f1a19aa86..769543e4e567 100644
--- a/pkgs/by-name/au/autoraise/package.nix
+++ b/pkgs/by-name/au/autoraise/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    description = "AutoRaise (and focus) a window when hovering over it with the mouse";
+    description = "Automatically raise and focus a window when hovering over it with the mouse";
     homepage = "https://github.com/sbmpost/AutoRaise";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ nickhu ];
diff --git a/pkgs/by-name/ba/bazel-kazel/package.nix b/pkgs/by-name/ba/bazel-kazel/package.nix
index 9144af8cf614..8ccb3727d1f6 100644
--- a/pkgs/by-name/ba/bazel-kazel/package.nix
+++ b/pkgs/by-name/ba/bazel-kazel/package.nix
@@ -22,7 +22,7 @@ buildGoModule rec {
   subPackages = [ "cmd/kazel" ];
 
   meta = with lib; {
-    description = "kazel - a BUILD file generator for go and bazel";
+    description = "A BUILD file generator for go and bazel";
     homepage = "https://github.com/kubernetes/repo-infra";
     license = licenses.asl20;
     maintainers = with maintainers; [ kalbasit ];
diff --git a/pkgs/by-name/bd/bdt/package.nix b/pkgs/by-name/bd/bdt/package.nix
index 7400c5d74d59..0d6146618a1b 100644
--- a/pkgs/by-name/bd/bdt/package.nix
+++ b/pkgs/by-name/bd/bdt/package.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage {
   cargoHash = "sha256-TikWh0U56x3HKca5Dj68Z59mOgedv+K5r+y7/CcpWa8=";
 
   meta = with lib; {
-    description = "boring data tool. A CLI tool to query parquet, json and avro files";
+    description = "CLI tool to query parquet, json and avro files";
     homepage = "https://github.com/datafusion-contrib/bdt";
     license = licenses.asl20;
     mainProgram = "bdt";
diff --git a/pkgs/by-name/be/beebeep/package.nix b/pkgs/by-name/be/beebeep/package.nix
index 929fc7dc1277..42a6dd4dc932 100644
--- a/pkgs/by-name/be/beebeep/package.nix
+++ b/pkgs/by-name/be/beebeep/package.nix
@@ -32,7 +32,7 @@ libsForQt5.mkDerivation rec {
 
   meta = {
     homepage = "https://www.beebeep.net/";
-    description = "BeeBEEP is the free office messenger that is indispensable in all those places where privacy and security are an essential requirement";
+    description = "Free office messenger that is indispensable in all those places where privacy and security are an essential requirement";
     mainProgram = "beebeep";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
diff --git a/pkgs/by-name/be/beeper-bridge-manager/package.nix b/pkgs/by-name/be/beeper-bridge-manager/package.nix
index b8d391ff3a51..879143264f92 100644
--- a/pkgs/by-name/be/beeper-bridge-manager/package.nix
+++ b/pkgs/by-name/be/beeper-bridge-manager/package.nix
@@ -18,7 +18,7 @@ buildGoModule rec {
   vendorHash = "sha256-yTNUxwnulQ+WbHdQbeNDghH4RPXurQMIgKDyXfrMxG8=";
 
   meta = {
-    description = "Tool for running self-hosted bridges with the Beeper Matrix server.";
+    description = "Tool for running self-hosted bridges with the Beeper Matrix server";
     homepage = "https://github.com/beeper/bridge-manager";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.heywoodlh ];
diff --git a/pkgs/by-name/be/bend/package.nix b/pkgs/by-name/be/bend/package.nix
index 7f0c34b0fcc0..24e551ae6e59 100644
--- a/pkgs/by-name/be/bend/package.nix
+++ b/pkgs/by-name/be/bend/package.nix
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage rec {
   '';
 
   meta = {
-    description = "Bend is a massively parallel, high-level programming language";
+    description = "Massively parallel, high-level programming language";
     homepage = "https://higherorderco.com/";
     license = lib.licenses.asl20;
     mainProgram = "bend";
diff --git a/pkgs/by-name/be/betterlockscreen/package.nix b/pkgs/by-name/be/betterlockscreen/package.nix
index ba1fce2551e0..eb0dec9f184d 100644
--- a/pkgs/by-name/be/betterlockscreen/package.nix
+++ b/pkgs/by-name/be/betterlockscreen/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "Fast and sweet looking lockscreen for linux systems with effects!";
+    description = "Fast and sweet looking lockscreen for linux systems with effects";
     homepage = "https://github.com/betterlockscreen/betterlockscreen";
     mainProgram = "betterlockscreen";
     license = licenses.mit;
diff --git a/pkgs/by-name/bi/bigquery-emulator/package.nix b/pkgs/by-name/bi/bigquery-emulator/package.nix
index 7f47611c10c5..b0bdc2b54223 100644
--- a/pkgs/by-name/bi/bigquery-emulator/package.nix
+++ b/pkgs/by-name/bi/bigquery-emulator/package.nix
@@ -34,7 +34,7 @@ buildGoModule.override
     doCheck = false;
 
     meta = {
-      description = "BigQuery emulator server implemented in Go.";
+      description = "BigQuery emulator server implemented in Go";
       homepage = "https://github.com/goccy/bigquery-emulator";
       changelog = "https://github.com/goccy/pname/releases/tag/v${version}";
       license = lib.licenses.mit;
diff --git a/pkgs/by-name/bi/bindle/package.nix b/pkgs/by-name/bi/bindle/package.nix
index 55f780753af1..5447b8dd57fa 100644
--- a/pkgs/by-name/bi/bindle/package.nix
+++ b/pkgs/by-name/bi/bindle/package.nix
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   meta = with lib; {
-    description = "Bindle: Aggregate Object Storage";
+    description = "Object Storage for Collections";
     homepage = "https://github.com/deislabs/bindle";
     license = licenses.asl20;
     maintainers = [ ];
diff --git a/pkgs/by-name/bl/blackfire/package.nix b/pkgs/by-name/bl/blackfire/package.nix
index f259918d415d..cbf5e5d26ee3 100644
--- a/pkgs/by-name/bl/blackfire/package.nix
+++ b/pkgs/by-name/bl/blackfire/package.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    description = "Blackfire Profiler agent and client";
+    description = "Profiler agent and client";
     homepage = "https://blackfire.io/";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
diff --git a/pkgs/by-name/bl/blaze/package.nix b/pkgs/by-name/bl/blaze/package.nix
index 4a0ecbbdd965..4b0568307701 100644
--- a/pkgs/by-name/bl/blaze/package.nix
+++ b/pkgs/by-name/bl/blaze/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = with lib; {
-    description = "high performance C++ math library";
+    description = "High performance C++ math library";
     homepage = "https://bitbucket.org/blaze-lib/blaze";
     license = with licenses; [ bsd3 ];
     maintainers = with maintainers; [ Madouura ];
diff --git a/pkgs/by-name/bl/blobby/package.nix b/pkgs/by-name/bl/blobby/package.nix
index abc10a1c32d3..ce2b8ce56e0b 100644
--- a/pkgs/by-name/bl/blobby/package.nix
+++ b/pkgs/by-name/bl/blobby/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    description = "Blobby volleyball game";
+    description = "Volleyball game";
     license = licenses.bsd3;
     platforms = platforms.linux;
     maintainers = with maintainers; [ raskin ];
diff --git a/pkgs/by-name/bl/bluesnooze/package.nix b/pkgs/by-name/bl/bluesnooze/package.nix
index 7fa0017646c4..58986d418627 100644
--- a/pkgs/by-name/bl/bluesnooze/package.nix
+++ b/pkgs/by-name/bl/bluesnooze/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Bluesnooze prevents your sleeping Mac from connecting to Bluetooth accessories";
+    description = "Prevents your sleeping Mac from connecting to Bluetooth accessories";
     homepage = "https://github.com/odlp/bluesnooze";
     changelog = "https://github.com/odlp/bluesnooze/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/bu/burp/package.nix b/pkgs/by-name/bu/burp/package.nix
index a37ca2faac41..4190bb458b6a 100644
--- a/pkgs/by-name/bu/burp/package.nix
+++ b/pkgs/by-name/bu/burp/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
   installFlags = [ "localstatedir=/tmp" ];
 
   meta = with lib; {
-    description = "BURP - BackUp and Restore Program";
+    description = "BackUp and Restore Program";
     homepage = "https://burp.grke.org";
     license = licenses.agpl3Plus;
     maintainers = with maintainers; [ arjan-s ];
