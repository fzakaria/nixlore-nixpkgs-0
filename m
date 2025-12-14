From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/29] python3Packages.insteon-frontend-home-assistant: point pypi to correctly named version
Date: Sun, 14 Dec 2025 16:00:59 +0000
Message-ID: <470777.patch.a766c330c61a@nixpkgs.nixlore.dev>
In-Reply-To: <470777@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777/commits/a766c330c61a12057c52f14c3d032780b40a3f0e
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../insteon-frontend-home-assistant/default.nix              | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix b/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
index dae6d98f7650..8a5d3df28259 100644
--- a/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
+++ b/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
@@ -14,8 +14,9 @@ buildPythonPackage rec {
   disabled = pythonOlder "3.10";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-NZwnx8tlXnsVCk4nvNjOg3cjSr2CnjqWcZG7xFTC2wA=";
+    inherit pname;
+    version = "0.5.0.post1";
+    hash = "sha256-tU4AcmYVaJ3qgiM/44SDRuoRJMFDQoN5FovrnDj2ZJA";
   };
 
   nativeBuildInputs = [ setuptools ];
