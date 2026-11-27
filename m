From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomelcloudhome: 0.3.1 -> 0.3.2
Date: Fri, 27 Nov 2026 23:26:02 +0000
Message-ID: <594381.patch.46730825c2ae@nixpkgs.nixlore.dev>
In-Reply-To: <594381@nixpkgs.nixlore.dev>
References: <594381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594381/commits/46730825c2ae1deba69b1824a035c098f74f05d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiomelcloudhome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiomelcloudhome/default.nix b/pkgs/development/python-modules/aiomelcloudhome/default.nix
index 41a07542d392..d1553592937b 100644
--- a/pkgs/development/python-modules/aiomelcloudhome/default.nix
+++ b/pkgs/development/python-modules/aiomelcloudhome/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiomelcloudhome";
-  version = "0.3.1";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "aiomelcloudhome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VN+9iERmAzTeqlJyCyktrh3Cwm2AR9LBhO0L4vfHsgE=";
+    hash = "sha256-oQcEas+svGxp9/qSPv4TiB15f2y25XtLsEr5dCtdpek=";
   };
 
   build-system = [ hatchling ];
