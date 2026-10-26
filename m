From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mitmproxy-rs: 0.12.11 -> 0.12.15
Date: Mon, 26 Oct 2026 11:45:29 +0000
Message-ID: <579190.patch.a2edae42ce9b@nixpkgs.nixlore.dev>
In-Reply-To: <579190@nixpkgs.nixlore.dev>
References: <579190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579190/commits/a2edae42ce9be0c0899c3586f681f9e8bd070d18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mitmproxy-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy-rs/default.nix b/pkgs/development/python-modules/mitmproxy-rs/default.nix
index a21dc3b06bd4..b882b8d72c4a 100644
--- a/pkgs/development/python-modules/mitmproxy-rs/default.nix
+++ b/pkgs/development/python-modules/mitmproxy-rs/default.nix
@@ -11,21 +11,21 @@
 
 buildPythonPackage rec {
   pname = "mitmproxy-rs";
-  version = "0.12.11";
+  version = "0.12.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mitmproxy";
     repo = "mitmproxy_rs";
     tag = "v${version}";
-    hash = "sha256-m4rep06gefuyTu41wT7OYALC3+ddjaXmK4i03iAxtxo=";
+    hash = "sha256-+C6v48Szlu4jHmYkcFhbNrJ9U4uxaVfN2wApMG/W9bI=";
   };
 
   buildAndTestSubdir = "mitmproxy-rs";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-k8yF1MlzxqbXrnYNuSAzW1q4UcN/S/hOmvKjkfzpqFg=";
+    hash = "sha256-xo/ev5jb9Qu8occzE069sykh2nQVBH1BTqn4vxeLo6U=";
   };
 
   nativeBuildInputs = [
