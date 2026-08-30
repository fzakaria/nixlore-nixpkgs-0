From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dash-core-components: enable __structuredAttrs
Date: Sun, 30 Aug 2026 10:34:22 +0000
Message-ID: <557969.patch.4399b792b7f2@nixpkgs.nixlore.dev>
In-Reply-To: <557969@nixpkgs.nixlore.dev>
References: <557969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557969/commits/4399b792b7f20f43eb81cba27253fbf0a1f300fc
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/dash-core-components/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dash-core-components/default.nix b/pkgs/development/python-modules/dash-core-components/default.nix
index 080e35bca6ef..575b4e569e01 100644
--- a/pkgs/development/python-modules/dash-core-components/default.nix
+++ b/pkgs/development/python-modules/dash-core-components/default.nix
@@ -10,6 +10,8 @@ buildPythonPackage (finalAttrs: {
   version = "2.0.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     pname = "dash_core_components";
     inherit (finalAttrs) version;
