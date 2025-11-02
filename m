From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] python313Packages.pproxy: nixfmt
Date: Sun, 02 Nov 2025 20:06:50 +0000
Message-ID: <457894.patch.6f14a69d4ebc@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/6f14a69d4ebcb8a50e905b5e2c5f1d15de6cc298
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pproxy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pproxy/default.nix b/pkgs/development/python-modules/pproxy/default.nix
index e3d26f1b90d7..f652fa2b13ac 100644
--- a/pkgs/development/python-modules/pproxy/default.nix
+++ b/pkgs/development/python-modules/pproxy/default.nix
@@ -28,7 +28,10 @@ buildPythonPackage rec {
   nativeBuildInputs = [ setuptools ];
 
   optional-dependencies = {
-    accelerated = [ pycryptodome uvloop ];
+    accelerated = [
+      pycryptodome
+      uvloop
+    ];
     sshtunnel = [ asyncssh ];
     quic = [ aioquic ];
     daemon = [ python-daemon ];
