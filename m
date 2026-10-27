From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memtree: 0.1.0-unstable-2025-06-10 -> 0-unstable-2025-06-10
Date: Tue, 27 Oct 2026 11:43:06 +0000
Message-ID: <579629.patch.8b20bcf8d811@nixpkgs.nixlore.dev>
In-Reply-To: <579629@nixpkgs.nixlore.dev>
References: <579629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579629/commits/8b20bcf8d8119c4f84b57c385d053727e7a77051
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtree/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/memtree/package.nix b/pkgs/by-name/me/memtree/package.nix
index d6a641405451..38d7badacfcc 100644
--- a/pkgs/by-name/me/memtree/package.nix
+++ b/pkgs/by-name/me/memtree/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "memtree";
-  version = "0.1.0-unstable-2025-06-10";
+  version = "0-unstable-2025-06-10";
   pyproject = true;
 
   src = fetchFromGitHub {
