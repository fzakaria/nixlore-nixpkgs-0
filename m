From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] lichess-external-engine: fix version
Date: Sat, 07 Feb 2026 11:39:22 +0000
Message-ID: <487931.patch.c31f84471bd1@nixpkgs.nixlore.dev>
In-Reply-To: <487931@nixpkgs.nixlore.dev>
References: <487931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487931/commits/c31f84471bd1f3f6e3466920c45ed2d94b628748
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lichess-external-engine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lichess-external-engine/package.nix b/pkgs/by-name/li/lichess-external-engine/package.nix
index 0b3f8d32082d..6b55cc4395bf 100644
--- a/pkgs/by-name/li/lichess-external-engine/package.nix
+++ b/pkgs/by-name/li/lichess-external-engine/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "lichess-external-engine";
-  version = "a6ef15a8e395eb609535857aabf18837ea7696cf";
+  version = "1.0.0-unstable-2024-05-10";
   pyproject = false;
 
   src = fetchFromGitHub {
