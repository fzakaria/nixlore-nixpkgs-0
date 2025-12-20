From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greaseweazle: 1.22 -> 1.23
Date: Sat, 20 Dec 2025 04:54:53 +0000
Message-ID: <472610.patch.030d58e7a93e@nixpkgs.nixlore.dev>
In-Reply-To: <472610@nixpkgs.nixlore.dev>
References: <472610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472610/commits/030d58e7a93e25f960b0a7793703d6b3293fcdb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greaseweazle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/greaseweazle/package.nix b/pkgs/by-name/gr/greaseweazle/package.nix
index 915d5910de06..78a65ff8f5f3 100644
--- a/pkgs/by-name/gr/greaseweazle/package.nix
+++ b/pkgs/by-name/gr/greaseweazle/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "greaseweazle";
-  version = "1.22";
+  version = "1.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "keirf";
     repo = "greaseweazle";
     rev = "v${version}";
-    hash = "sha256-Ki4OvtcFn5DH87OCWY7xN9fRhGxlzS9QIuQCJxPWJco=";
+    hash = "sha256-ey9srzGnyaZ5TmeSXo7AQwh93Iufim41mgJnJXHSIyc=";
   };
 
   build-system = with python3.pkgs; [
