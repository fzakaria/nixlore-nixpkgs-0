From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.notifications-python-client: 10.0.1 -> 12.1.0
Date: Thu, 28 May 2026 22:19:34 +0000
Message-ID: <525374.patch.89c431eff475@nixpkgs.nixlore.dev>
In-Reply-To: <525374@nixpkgs.nixlore.dev>
References: <525374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525374/commits/89c431eff475cea7431320169a01c9459281263b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/notifications-python-client/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/notifications-python-client/default.nix b/pkgs/development/python-modules/notifications-python-client/default.nix
index 678c3b4f7dc0..4386b785c5f0 100644
--- a/pkgs/development/python-modules/notifications-python-client/default.nix
+++ b/pkgs/development/python-modules/notifications-python-client/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "notifications-python-client";
-  version = "10.0.1";
+  version = "12.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alphagov";
     repo = "notifications-python-client";
     tag = version;
-    hash = "sha256-k4q6FS3wjolt4+qtDQlunBLmCCPgLgrhr8zgOMEX4QU=";
+    hash = "sha256-jaNALtQQBxBE2ofBw9ZXC4z5VCnclAAHYvPMTBK74tY=";
   };
 
   postPatch = ''
