From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.signal: 1.4.7 -> 1.4.8
Date: Sat, 15 Aug 2026 16:23:05 +0000
Message-ID: <553028.patch.7b7f381bc7b7@nixpkgs.nixlore.dev>
In-Reply-To: <553028@nixpkgs.nixlore.dev>
References: <553028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553028/commits/7b7f381bc7b767e20d588381938183e9cfc4808e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/signal/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/octave-modules/signal/default.nix b/pkgs/development/octave-modules/signal/default.nix
index 296278341448..47dd6db4476d 100644
--- a/pkgs/development/octave-modules/signal/default.nix
+++ b/pkgs/development/octave-modules/signal/default.nix
@@ -8,13 +8,13 @@
 
 buildOctavePackage rec {
   pname = "signal";
-  version = "1.4.7";
+  version = "1.4.8";
 
   src = fetchFromGitHub {
     owner = "gnu-octave";
     repo = "octave-signal";
-    tag = "${version}";
-    sha256 = "sha256-4E57x2hweO1TfpjBRRvsyQA/o83XJLrRKa5vqUA0t3s=";
+    tag = version;
+    sha256 = "sha256-0Nq/3TDsJ9b14so99z8Y9864JZThfORn4Bc8rtfMnBk=";
   };
 
   requiredOctavePackages = [
