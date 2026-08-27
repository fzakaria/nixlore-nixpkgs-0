From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re-flex: 6.3.0 -> 6.5.0
Date: Thu, 27 Aug 2026 08:41:07 +0000
Message-ID: <556969.patch.a6c5d0f6967d@nixpkgs.nixlore.dev>
In-Reply-To: <556969@nixpkgs.nixlore.dev>
References: <556969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556969/commits/a6c5d0f6967d5b006ab5b3ad92deceec6f5b446c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re-flex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/re-flex/package.nix b/pkgs/by-name/re/re-flex/package.nix
index 4461637611d4..52efd147b4fc 100644
--- a/pkgs/by-name/re/re-flex/package.nix
+++ b/pkgs/by-name/re/re-flex/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "re-flex";
-  version = "6.3.0";
+  version = "6.5.0";
 
   src = fetchFromGitHub {
     owner = "Genivia";
     repo = "RE-flex";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+wQyNmHfWQxO58q0M7hrW2xp8i6xrwb8oHAjfZLiI28=";
+    hash = "sha256-ixyu0FvBMPdTTTjbhvnspxeIEylJyWk5u60YsNlcp38=";
   };
 
   outputs = [
