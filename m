From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bookworm: fix version scheme
Date: Thu, 16 Jul 2026 00:04:53 +0000
Message-ID: <542412.patch.02c6bf43d816@nixpkgs.nixlore.dev>
In-Reply-To: <542412@nixpkgs.nixlore.dev>
References: <542412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542412/commits/02c6bf43d81692d1e1f10edd771b8ded7eb4ede0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bookworm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bookworm/package.nix b/pkgs/by-name/bo/bookworm/package.nix
index 3bb6790f0574..3378df6a5ef3 100644
--- a/pkgs/by-name/bo/bookworm/package.nix
+++ b/pkgs/by-name/bo/bookworm/package.nix
@@ -30,7 +30,7 @@
 
 stdenv.mkDerivation {
   pname = "bookworm";
-  version = "unstable-2026-05-28";
+  version = "1.1.2-unstable-2026-05-28";
 
   src = fetchFromGitHub {
     owner = "babluboy";
