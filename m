From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eurotronic-cometblue-ha: 1.4.0 -> 2.0.0
Date: Sat, 17 Oct 2026 07:16:36 +0000
Message-ID: <575158.patch.53edfc8fb73a@nixpkgs.nixlore.dev>
In-Reply-To: <575158@nixpkgs.nixlore.dev>
References: <575158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575158/commits/53edfc8fb73a0ff0b707121b7d8ba300d4e106a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eurotronic-cometblue-ha/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eurotronic-cometblue-ha/default.nix b/pkgs/development/python-modules/eurotronic-cometblue-ha/default.nix
index ad6b99a36788..243c88a5c96f 100644
--- a/pkgs/development/python-modules/eurotronic-cometblue-ha/default.nix
+++ b/pkgs/development/python-modules/eurotronic-cometblue-ha/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "eurotronic-cometblue-ha";
-  version = "1.4.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rikroe";
     repo = "eurotronic-cometblue";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j3UuN0Cmb2mOo3QGqy0wu19+vRyMahclXKyka2Vy10w=";
+    hash = "sha256-9tWrogfv6veRRokrOs017yDnmVoAb5mt5M9yY6QJhrc=";
   };
 
   build-system = [ pdm-backend ];
