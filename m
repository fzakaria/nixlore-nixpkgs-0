From: "iamkaran" <kforkaranveer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapzap: 6.3.2 -> 6.3.3
Date: Fri, 06 Mar 2026 17:09:22 +0000
Message-ID: <497274.patch.5fb3aaac7f51@nixpkgs.nixlore.dev>
In-Reply-To: <497274@nixpkgs.nixlore.dev>
References: <497274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497274/commits/5fb3aaac7f51c44225c34799b0db17a9257f86a1
X-GitHub-Login: iamkaran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapzap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
index b3b2fa1dd18b..7107b7000203 100644
--- a/pkgs/by-name/za/zapzap/package.nix
+++ b/pkgs/by-name/za/zapzap/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "zapzap";
-  version = "6.3.2";
+  version = "6.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rafatosta";
     repo = "zapzap";
     tag = finalAttrs.version;
-    hash = "sha256-PWs6W22ksZmPu3H3Yk535t0J4rfwGov5XaKMJBCXIIA=";
+    hash = "sha256-Vdk/Vk95fm/VWsvICmtdXKXwcFs3t5a7tdPZIcisvMU=";
   };
 
   nativeBuildInputs = [
