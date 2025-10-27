From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] instawow: 6.0.0 -> 7.0.0
Date: Mon, 27 Oct 2025 04:29:28 +0000
Message-ID: <456080.patch.428f96eaf451@nixpkgs.nixlore.dev>
In-Reply-To: <456080@nixpkgs.nixlore.dev>
References: <456080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456080/commits/428f96eaf45139ac2b9b8569b181adcc5cca0220
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/instawow/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/instawow/package.nix b/pkgs/by-name/in/instawow/package.nix
index 8a947eff0e16..475cefd78fd2 100644
--- a/pkgs/by-name/in/instawow/package.nix
+++ b/pkgs/by-name/in/instawow/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "instawow";
-  version = "6.0.0";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "layday";
     repo = "instawow";
     tag = "v${version}";
-    hash = "sha256-NFs8+BUXJEn64TDojG/xkH1O+zZurv0PWY+YDhu2mQY=";
+    hash = "sha256-dT1oiPX+id0g28I9I/WJS9G6hyeHHGx5mWvNKXX1Wus=";
   };
 
   extras = [ ]; # Disable GUI, most dependencies are not packaged.
@@ -34,6 +34,7 @@ python3.pkgs.buildPythonApplication rec {
       diskcache
       iso8601
       loguru
+      multidict
       packaging
       pluggy
       prompt-toolkit
