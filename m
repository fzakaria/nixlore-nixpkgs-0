From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cambrinary: unstable-2023-07-16 -> 0.1.3
Date: Sun, 07 Sep 2025 05:24:29 +0000
Message-ID: <440828.patch.ce63e109d707@nixpkgs.nixlore.dev>
In-Reply-To: <440828@nixpkgs.nixlore.dev>
References: <440828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440828/commits/ce63e109d7078965b7dccc7622307fc68acf0d19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cambrinary/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/cambrinary/default.nix b/pkgs/applications/misc/cambrinary/default.nix
index f659a043e09a..121b01f1d3f6 100644
--- a/pkgs/applications/misc/cambrinary/default.nix
+++ b/pkgs/applications/misc/cambrinary/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonApplication {
   pname = "cambrinary";
-  version = "unstable-2023-07-16";
+  version = "0.1.3";
   format = "pyproject";
 
   src = fetchFromGitHub {
