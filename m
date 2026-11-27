From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] prosody: remove mirror230469 from maintainers
Date: Fri, 27 Nov 2026 05:54:32 +0000
Message-ID: <593979.patch.10fce02ccaee@nixpkgs.nixlore.dev>
In-Reply-To: <593979@nixpkgs.nixlore.dev>
References: <593979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593979/commits/10fce02ccaee6ef0af89eaf593683dffd60e5e49
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Sandro Jäckel <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/pr/prosody/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pr/prosody/package.nix b/pkgs/by-name/pr/prosody/package.nix
index ad3681b5f571..ccfa2d7e7805 100644
--- a/pkgs/by-name/pr/prosody/package.nix
+++ b/pkgs/by-name/pr/prosody/package.nix
@@ -108,7 +108,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "prosody";
     maintainers = with lib.maintainers; [
       toastal
-      mirror230469
       SuperSandro2000
       haansn08
     ];
