From: "L14m" <liamthexpl0rer@l14mx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] livekit: 1.13.10 -> 1.13.11
Date: Sun, 25 Oct 2026 13:42:14 +0000
Message-ID: <578804.patch.29e1e62fc3e9@nixpkgs.nixlore.dev>
In-Reply-To: <578804@nixpkgs.nixlore.dev>
References: <578804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578804/commits/29e1e62fc3e9f5aa0a355f531f7f4aeb8ee0b446
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/livekit/package.nix b/pkgs/by-name/li/livekit/package.nix
index af038c68569a..b4e58c2f08e4 100644
--- a/pkgs/by-name/li/livekit/package.nix
+++ b/pkgs/by-name/li/livekit/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "livekit";
-  version = "1.13.10";
+  version = "1.13.11";
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "livekit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+Dg25hhJjzvIf+XHVqfrVJy0F1/MkL8/qwyE0Fzze4E=";
+    hash = "sha256-01HXiAbZEdnDd5lYwFyStIcHUINiPimDu38HpXut2YQ=";
   };
 
-  vendorHash = "sha256-lsYM/3UB+SWsIzvbrswx1pLm/ersoeZi+Tf8h2wec10=";
+  vendorHash = "sha256-8tQI9KRMV4YXAT1Hoz/hLJ4RD1G4MrSsqv5o3xXG9YY=";
 
   subPackages = [ "cmd/server" ];
 
