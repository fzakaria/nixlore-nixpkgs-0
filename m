From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazam: 1.5.5-unstable-2025-01-02 -> 1.4.4
Date: Tue, 26 Aug 2025 05:19:42 +0000
Message-ID: <437015.patch.eeed3ca7d961@nixpkgs.nixlore.dev>
In-Reply-To: <437015@nixpkgs.nixlore.dev>
References: <437015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437015/commits/eeed3ca7d961488cd8a3ef44ca1c5b0c7ed4a6f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazam/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kazam/package.nix b/pkgs/by-name/ka/kazam/package.nix
index 46263afb0a8e..2c9878b18331 100644
--- a/pkgs/by-name/ka/kazam/package.nix
+++ b/pkgs/by-name/ka/kazam/package.nix
@@ -18,7 +18,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "kazam";
-  version = "1.5.5-unstable-2025-01-02";
+  version = "1.4.4";
   pyproject = true;
 
   src = fetchFromGitHub {
