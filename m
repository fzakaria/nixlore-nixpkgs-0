From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dbacl: add kamadorueda to maintainers
Date: Tue, 24 Nov 2026 18:13:05 +0000
Message-ID: <592666.patch.d7d46a76b8e1@nixpkgs.nixlore.dev>
In-Reply-To: <592666@nixpkgs.nixlore.dev>
References: <592666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592666/commits/d7d46a76b8e1db0b27c3bff144ff8ff09b72e9e6
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/db/dbacl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/db/dbacl/package.nix b/pkgs/by-name/db/dbacl/package.nix
index 07f974ddda6a..03e54d513102 100644
--- a/pkgs/by-name/db/dbacl/package.nix
+++ b/pkgs/by-name/db/dbacl/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://dbacl.sourceforge.net/";
     longDescription = "a digramic Bayesian classifier for text recognition.";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     license = lib.licenses.gpl3;
     platforms = lib.platforms.unix;
   };
