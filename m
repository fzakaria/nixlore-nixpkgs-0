From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mitmproxy-rs: 0.12.15 -> 0.12.16
Date: Thu, 19 Nov 2026 06:30:55 +0000
Message-ID: <590241.patch.ac8a62a60c33@nixpkgs.nixlore.dev>
In-Reply-To: <590241@nixpkgs.nixlore.dev>
References: <590241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590241/commits/ac8a62a60c33cbf701f916d385117e714a4cecc4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mitmproxy-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy-rs/default.nix b/pkgs/development/python-modules/mitmproxy-rs/default.nix
index b882b8d72c4a..c851226fbc57 100644
--- a/pkgs/development/python-modules/mitmproxy-rs/default.nix
+++ b/pkgs/development/python-modules/mitmproxy-rs/default.nix
@@ -11,21 +11,21 @@
 
 buildPythonPackage rec {
   pname = "mitmproxy-rs";
-  version = "0.12.15";
+  version = "0.12.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mitmproxy";
     repo = "mitmproxy_rs";
     tag = "v${version}";
-    hash = "sha256-+C6v48Szlu4jHmYkcFhbNrJ9U4uxaVfN2wApMG/W9bI=";
+    hash = "sha256-LpaFFA3Hl55MpG0cppksnGjwNPGcHqcxIFgM9RuiPyM=";
   };
 
   buildAndTestSubdir = "mitmproxy-rs";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-xo/ev5jb9Qu8occzE069sykh2nQVBH1BTqn4vxeLo6U=";
+    hash = "sha256-Qn0eB8mCgZjCMQswDdVXqqCo9gvXEC+y+GnbUhhtBao=";
   };
 
   nativeBuildInputs = [
