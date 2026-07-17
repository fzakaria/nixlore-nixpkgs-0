From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joomscan: fix version scheme
Date: Fri, 17 Jul 2026 22:33:23 +0000
Message-ID: <543076.patch.d68638dd3b4b@nixpkgs.nixlore.dev>
In-Reply-To: <543076@nixpkgs.nixlore.dev>
References: <543076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543076/commits/d68638dd3b4ba80ab8c2c4aa7e1b0d959093c01e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joomscan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joomscan/package.nix b/pkgs/by-name/jo/joomscan/package.nix
index 8f145f05a443..40780daa182d 100644
--- a/pkgs/by-name/jo/joomscan/package.nix
+++ b/pkgs/by-name/jo/joomscan/package.nix
@@ -16,7 +16,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "joomscan";
-  version = "unstable-2021-06-08";
+  version = "0.0.7-unstable-2021-06-08";
 
   src = fetchFromGitHub {
     owner = "owasp";
