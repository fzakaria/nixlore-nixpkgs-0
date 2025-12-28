From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] less: adopt
Date: Sun, 28 Dec 2025 15:08:29 +0000
Message-ID: <474817.patch.6d27af7b8cb9@nixpkgs.nixlore.dev>
In-Reply-To: <474817@nixpkgs.nixlore.dev>
References: <474817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474817/commits/6d27af7b8cb9cd2dc319039f5214f7334eae9030
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 894bad3127d1958619360621db8590cb119265f6)
---
 pkgs/by-name/le/less/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
index 9a9dac3e02b2..e3ee393a0306 100644
--- a/pkgs/by-name/le/less/package.nix
+++ b/pkgs/by-name/le/less/package.nix
@@ -54,8 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     mainProgram = "less";
     maintainers = with lib.maintainers; [
-      # not active
+      # dtzWill is not active
       dtzWill
+      mdaniels5757
     ];
     platforms = lib.platforms.unix;
   };
