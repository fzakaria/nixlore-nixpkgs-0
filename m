From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] time-decode: 10.4.2 -> 11.0.0
Date: Fri, 23 Oct 2026 13:35:22 +0000
Message-ID: <577868.patch.d65636608855@nixpkgs.nixlore.dev>
In-Reply-To: <577868@nixpkgs.nixlore.dev>
References: <577868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577868/commits/d656366088551e506ac244b39a3d8eb4456ce45b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/time-decode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/time-decode/package.nix b/pkgs/by-name/ti/time-decode/package.nix
index 2adfe3474382..7cb69158c0d4 100644
--- a/pkgs/by-name/ti/time-decode/package.nix
+++ b/pkgs/by-name/ti/time-decode/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "time-decode";
-  version = "10.4.2";
+  version = "11.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "digitalsleuth";
     repo = "time_decode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-icSMwPtJShFtzbzo0HaMaaq8yUdzJsuwJc3sHAzhsf4=";
+    hash = "sha256-Ov6byoIivoXumfOg1aA9rqtnlt9qzlUh+6HOwFEPIEo=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
