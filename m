From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.applicationinsights: use __structuredAttrs
Date: Fri, 05 Jun 2026 02:44:20 +0000
Message-ID: <528192.patch.2f3dc172218e@nixpkgs.nixlore.dev>
In-Reply-To: <528192@nixpkgs.nixlore.dev>
References: <528192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528192/commits/2f3dc172218e247c01b424715dc3baae84077fb7
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/applicationinsights/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/applicationinsights/default.nix b/pkgs/development/python-modules/applicationinsights/default.nix
index 21f05475e67b..49f58a6f8cfe 100644
--- a/pkgs/development/python-modules/applicationinsights/default.nix
+++ b/pkgs/development/python-modules/applicationinsights/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
   pname = "applicationinsights";
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-C3YfPvBoCs9HMZBt/BgH+qbypXFornRZLbAISmCZ97M=";
