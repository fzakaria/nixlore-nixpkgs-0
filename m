From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hijridate: 2.5.0 -> 2.6.0
Date: Fri, 09 Jan 2026 16:12:54 +0000
Message-ID: <478455.patch.57d3dad58fe9@nixpkgs.nixlore.dev>
In-Reply-To: <478455@nixpkgs.nixlore.dev>
References: <478455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478455/commits/57d3dad58fe99334effb92016b3ee40ca42d29c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hijridate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hijridate/default.nix b/pkgs/development/python-modules/hijridate/default.nix
index f440f6c427ce..afa2ca565f0d 100644
--- a/pkgs/development/python-modules/hijridate/default.nix
+++ b/pkgs/development/python-modules/hijridate/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "hijridate";
-  version = "2.5.0";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dralshehri";
     repo = "hijridate";
     tag = "v${version}";
-    hash = "sha256-IT5OnFDuNQ9tMfuZ5pFqnAPd7nspIfAmeN6Pqtn0OwA=";
+    hash = "sha256-xnFF81l1ZqtH91NzYvjzXpXpN/zeHdARJYx6L5VNBSo=";
   };
 
   build-system = [
