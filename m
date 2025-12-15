From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.insteon-frontend-home-assistant: point pypi to correctly named version
Date: Mon, 15 Dec 2025 23:14:08 +0000
Message-ID: <471179.patch.6f2ca1ac2280@nixpkgs.nixlore.dev>
In-Reply-To: <471179@nixpkgs.nixlore.dev>
References: <471179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471179/commits/6f2ca1ac2280007c53c785dd60c5156f06fac1d0
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../insteon-frontend-home-assistant/default.nix              | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix b/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
index dae6d98f7650..ea8684f43dd9 100644
--- a/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
+++ b/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
@@ -14,8 +14,9 @@ buildPythonPackage rec {
   disabled = pythonOlder "3.10";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-NZwnx8tlXnsVCk4nvNjOg3cjSr2CnjqWcZG7xFTC2wA=";
+    pname = "insteon-frontend-home-assistant";
+    version = "0.5.0.post1";
+    hash = "sha256-tU4AcmYVaJ3qgiM/44SDRuoRJMFDQoN5FovrnDj2ZJA";
   };
 
   nativeBuildInputs = [ setuptools ];
