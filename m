From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.downloader-cli: 0.3.4 -> 2019.11.15
Date: Sat, 09 May 2026 21:15:33 +0000
Message-ID: <518502.patch.5af78a0407ed@nixpkgs.nixlore.dev>
In-Reply-To: <518502@nixpkgs.nixlore.dev>
References: <518502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518502/commits/5af78a0407edf420feb9216603002d454b0f6329
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/downloader-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/downloader-cli/default.nix b/pkgs/development/python-modules/downloader-cli/default.nix
index 39e1f8dd249f..0b1c18c136f2 100644
--- a/pkgs/development/python-modules/downloader-cli/default.nix
+++ b/pkgs/development/python-modules/downloader-cli/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "downloader-cli";
-  version = "0.3.4";
+  version = "2019.11.15";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "deepjyoti30";
     repo = "downloader-cli";
     tag = version;
-    hash = "sha256-E2K3n9qCQofm4gXu1l7/0iMoJsniuzhsBUplr4aZ39s=";
+    hash = "sha256-2dH033mhV0WI84n9vcXYX1hBckKj3I+N/4TG3x/WoVE=";
   };
 
   propagatedBuildInputs = [ urllib3 ];
