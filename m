From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reddsaver: fix erroned attribute
Date: Tue, 16 Jun 2026 20:37:08 +0000
Message-ID: <532458.patch.e589e6ad5dee@nixpkgs.nixlore.dev>
In-Reply-To: <532458@nixpkgs.nixlore.dev>
References: <532458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532458/commits/e589e6ad5dee25c7dbe232b8cbd14c3c60c3f4cc
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reddsaver/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/re/reddsaver/package.nix b/pkgs/by-name/re/reddsaver/package.nix
index c3536d8a9c7a..e37100aafe6d 100644
--- a/pkgs/by-name/re/reddsaver/package.nix
+++ b/pkgs/by-name/re/reddsaver/package.nix
@@ -22,9 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
 
-  # package does not contain tests as of v0.3.3
-  docCheck = false;
-
   meta = {
     description = "CLI tool to download saved media from Reddit";
     homepage = "https://github.com/manojkarthick/reddsaver";
