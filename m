From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easylpac: 0.8.0.3 -> 0.8.1.1
Date: Sun, 23 Aug 2026 15:06:15 +0000
Message-ID: <555768.patch.fe4661829d95@nixpkgs.nixlore.dev>
In-Reply-To: <555768@nixpkgs.nixlore.dev>
References: <555768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555768/commits/fe4661829d95bc07b152ab99d2f97f00c15c0003
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easylpac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/easylpac/package.nix b/pkgs/by-name/ea/easylpac/package.nix
index 6daf5336d351..0db25dfc1bc2 100644
--- a/pkgs/by-name/ea/easylpac/package.nix
+++ b/pkgs/by-name/ea/easylpac/package.nix
@@ -22,16 +22,16 @@
 
 buildGoModule rec {
   pname = "easylpac";
-  version = "0.8.0.3";
+  version = "0.8.1.1";
 
   src = fetchFromGitHub {
     owner = "creamlike1024";
     repo = "EasyLPAC";
     tag = version;
-    hash = "sha256-q76p0BqrG8opuTClYKLfmM5hdziJIrZCwQmg2NkzW/E=";
+    hash = "sha256-xMXi+AJjbKX7RlcUAutbL/Gfg+DoltSldQza7YMgUWU=";
   };
 
-  vendorHash = "sha256-52I8hlnoHPhygwr0dxDP50X2A7Gsh0v/0SGQFH3FG/8=";
+  vendorHash = "sha256-9tDXkrTX2usGfmmX5Gt8izQEk6/A3ckwQJfHZ5bSjV4=";
 
   nativeBuildInputs = [
     copyDesktopItems
