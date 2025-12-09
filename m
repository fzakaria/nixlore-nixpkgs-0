From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fblog: add progrm_jarvis to maintainers
Date: Tue, 09 Dec 2025 16:38:53 +0000
Message-ID: <469341.patch.372901bdcfb1@nixpkgs.nixlore.dev>
In-Reply-To: <469341@nixpkgs.nixlore.dev>
References: <469341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469341/commits/372901bdcfb1e2bf7d0bcd8f6786467ec22b8b11
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 38331062de08cd1fa47e6f30fd8187e25f909fe9)
---
 pkgs/by-name/fb/fblog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fb/fblog/package.nix b/pkgs/by-name/fb/fblog/package.nix
index 90893c9e6987..b2c0b8e8daaa 100644
--- a/pkgs/by-name/fb/fblog/package.nix
+++ b/pkgs/by-name/fb/fblog/package.nix
@@ -22,6 +22,6 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "fblog";
     homepage = "https://github.com/brocode/fblog";
     license = licenses.wtfpl;
-    maintainers = [ ];
+    maintainers = [ maintainers.progrm_jarvis ];
   };
 }
