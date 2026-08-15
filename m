From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octavePackages.signal: 1.4.7 -> 1.4.8
Date: Sat, 15 Aug 2026 18:16:43 +0000
Message-ID: <553053.patch.5e38eca0d4b1@nixpkgs.nixlore.dev>
In-Reply-To: <553053@nixpkgs.nixlore.dev>
References: <553053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553053/commits/5e38eca0d4b150e7ffff41aaaa93d8d2bcc400b6
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/signal/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/octave-modules/signal/default.nix b/pkgs/development/octave-modules/signal/default.nix
index c72607b1e2f0..3b9a42edd890 100644
--- a/pkgs/development/octave-modules/signal/default.nix
+++ b/pkgs/development/octave-modules/signal/default.nix
@@ -11,13 +11,13 @@
 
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
