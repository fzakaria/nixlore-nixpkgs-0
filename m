From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.homematicip: enable darwin support
Date: Sun, 25 Oct 2026 09:16:35 +0000
Message-ID: <578706.patch.58f11b52e2f2@nixpkgs.nixlore.dev>
In-Reply-To: <578706@nixpkgs.nixlore.dev>
References: <578706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578706/commits/58f11b52e2f275586fd4e1bb5c46ff05a1c5a3e7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/homematicip/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/homematicip/default.nix b/pkgs/development/python-modules/homematicip/default.nix
index 62c56a836fac..93c039a3e0ff 100644
--- a/pkgs/development/python-modules/homematicip/default.nix
+++ b/pkgs/development/python-modules/homematicip/default.nix
@@ -18,6 +18,8 @@ buildPythonPackage (finalAttrs: {
   version = "2.19.1";
   pyproject = true;
 
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "hahn-th";
     repo = "homematicip-rest-api";
