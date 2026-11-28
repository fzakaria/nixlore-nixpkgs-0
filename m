From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrisco: 0.8.1 -> 0.9.0
Date: Sat, 28 Nov 2026 09:12:42 +0000
Message-ID: <594515.patch.ee3b189c484e@nixpkgs.nixlore.dev>
In-Reply-To: <594515@nixpkgs.nixlore.dev>
References: <594515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594515/commits/ee3b189c484ed6679ed696703688b0c248e74829
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OnFreund/pyrisco/compare/v0.8.1...v0.9.0

Changelog: https://github.com/OnFreund/pyrisco/releases/tag/v0.9.0
---
 pkgs/development/python-modules/pyrisco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyrisco/default.nix b/pkgs/development/python-modules/pyrisco/default.nix
index eb90bc22b928..6da80b8dc3c6 100644
--- a/pkgs/development/python-modules/pyrisco/default.nix
+++ b/pkgs/development/python-modules/pyrisco/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyrisco";
-  version = "0.8.1";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OnFreund";
     repo = "pyrisco";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kk72tWbRESl3BgEHBA6eyvsaapl41TxNCCSCUjJa+V0=";
+    hash = "sha256-Stv/WKoGsfdfQMHI4xZEgqhWZ90Ni+kUg3bTKonnJsw=";
   };
 
   build-system = [
