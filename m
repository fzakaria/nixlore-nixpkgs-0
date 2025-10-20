From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] editline: 1.17.1-unstable-2025-05-24 -> 2.1.0
Date: Mon, 20 Oct 2025 18:11:20 +0000
Message-ID: <453935.patch.77245380ea94@nixpkgs.nixlore.dev>
In-Reply-To: <453935@nixpkgs.nixlore.dev>
References: <453935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453935/commits/77245380ea94f0dba6b860a404dd920912bcfa1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/editline/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/editline/package.nix b/pkgs/by-name/ed/editline/package.nix
index 9a46aa80f8ea..53f3a82f9bb3 100644
--- a/pkgs/by-name/ed/editline/package.nix
+++ b/pkgs/by-name/ed/editline/package.nix
@@ -16,7 +16,7 @@ assert lib.assertMsg (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "editline";
-  version = "1.17.1-unstable-2025-05-24";
+  version = "2.1.0";
   src = fetchFromGitHub {
     owner = "troglobit";
     repo = "editline";
