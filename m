From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.prometheus-fastapi-instrumenter: set structuredAttrs
Date: Mon, 06 Jul 2026 07:33:57 +0000
Message-ID: <538898.patch.bd9b7a7facde@nixpkgs.nixlore.dev>
In-Reply-To: <538898@nixpkgs.nixlore.dev>
References: <538898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538898/commits/bd9b7a7facdedd67ad61ce9ecb731cc56e7850af
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/prometheus-fastapi-instrumentator/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix b/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
index 373adf5bc40d..7616e6c2ea3d 100644
--- a/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
+++ b/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
@@ -23,6 +23,7 @@ buildPythonPackage (finalAttrs: {
   pname = "prometheus-fastapi-instrumentator";
   version = "7.1.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "trallnag";
