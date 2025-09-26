From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudgoat: 2.3.0 -> 2.3.1
Date: Fri, 26 Sep 2025 18:25:28 +0000
Message-ID: <446423.patch.637551545931@nixpkgs.nixlore.dev>
In-Reply-To: <446423@nixpkgs.nixlore.dev>
References: <446423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446423/commits/6375515459314e1c609c848664655168518b25ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudgoat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloudgoat/package.nix b/pkgs/by-name/cl/cloudgoat/package.nix
index de5b138fb319..5a10d0794baa 100644
--- a/pkgs/by-name/cl/cloudgoat/package.nix
+++ b/pkgs/by-name/cl/cloudgoat/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "cloudgoat";
-  version = "2.3.0";
+  version = "2.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RhinoSecurityLabs";
     repo = "cloudgoat";
     tag = "v${version}";
-    hash = "sha256-xDUDpdEluYKudrjIYOoQWNvF8BoC/VpSVdV5pzfLoMc=";
+    hash = "sha256-GYhi4rh+JXyUQkRkE5XsbczWbGEt1zqsALBQcwRWJbI=";
   };
 
   build-system = with python3.pkgs; [ poetry-core ];
