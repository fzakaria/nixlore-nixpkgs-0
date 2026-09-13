From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.free-proxy: 1.2.3 -> 1.3.1
Date: Sun, 13 Sep 2026 23:31:01 +0000
Message-ID: <563036.patch.7e7617b28bc7@nixpkgs.nixlore.dev>
In-Reply-To: <563036@nixpkgs.nixlore.dev>
References: <563036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563036/commits/7e7617b28bc730e7bb9a633cca386af8cb7aa57d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/free-proxy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/free-proxy/default.nix b/pkgs/development/python-modules/free-proxy/default.nix
index c3915adc2216..4e4faf639cea 100644
--- a/pkgs/development/python-modules/free-proxy/default.nix
+++ b/pkgs/development/python-modules/free-proxy/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "free-proxy";
-  version = "1.2.3";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jundymek";
     repo = "free-proxy";
     tag = "v${version}";
-    hash = "sha256-DKeeVfZaDaJg9kwnjFQPhfx4ayebrqJiQmpZjgmeR0c=";
+    hash = "sha256-OtOTzRJ35ttCIhPZQMujwQtqTQMNAXJYaBJS/Cm6sGY=";
   };
 
   build-system = [ setuptools ];
