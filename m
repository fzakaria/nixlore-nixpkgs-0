From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.json-schema-to-pydantic: 0.4.9 -> 0.4.11
Date: Wed, 11 Mar 2026 11:13:51 +0000
Message-ID: <498807.patch.2d11d4d12583@nixpkgs.nixlore.dev>
In-Reply-To: <498807@nixpkgs.nixlore.dev>
References: <498807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498807/commits/2d11d4d12583b94b071ff0a956efb9e5217e40e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/json-schema-to-pydantic/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/json-schema-to-pydantic/default.nix b/pkgs/development/python-modules/json-schema-to-pydantic/default.nix
index 95fe4833768e..832f2651c50d 100644
--- a/pkgs/development/python-modules/json-schema-to-pydantic/default.nix
+++ b/pkgs/development/python-modules/json-schema-to-pydantic/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "json-schema-to-pydantic";
-  version = "0.4.9";
+  version = "0.4.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "richard-gyiko";
     repo = "json-schema-to-pydantic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j3E3jkb9l5s4JnGeBACG4/GznB1F+S2Fh0ncZEvvXuM=";
+    hash = "sha256-9T7ScIf5jJBbldNwLHEchrctr3V4LmqxNGhor6QIzO4=";
   };
 
   build-system = [
