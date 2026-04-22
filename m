From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sc: 7.16_1.1.4 -> 7.16_1.2.0
Date: Wed, 22 Apr 2026 13:04:27 +0000
Message-ID: <512379.patch.20550243c09b@nixpkgs.nixlore.dev>
In-Reply-To: <512379@nixpkgs.nixlore.dev>
References: <512379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512379/commits/20550243c09baa0ab757e1b3b461515a13843a54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/sc/package.nix b/pkgs/by-name/sc/sc/package.nix
index 2e1542072404..4358fa4b2e25 100644
--- a/pkgs/by-name/sc/sc/package.nix
+++ b/pkgs/by-name/sc/sc/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sc";
-  version = "7.16_1.1.4";
+  version = "7.16_1.2.0";
 
   src = fetchFromGitHub {
     repo = "sc";
     owner = "n-t-roff";
     tag = finalAttrs.version;
-    hash = "sha256-qC7UQQqprT0Td7TCCe7iB9qJIBp47GW3aBAon27Katg=";
+    hash = "sha256-4Ma3JWrK2udMLEAUboBGzfLTQjX+TdXG7ygvhS14BiM=";
   };
 
   buildInputs = [ ncurses ];
