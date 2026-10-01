From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] centrifugo: 6.9.6 -> 6.9.7
Date: Thu, 01 Oct 2026 08:25:15 +0000
Message-ID: <568936.patch.625a5a59921f@nixpkgs.nixlore.dev>
In-Reply-To: <568936@nixpkgs.nixlore.dev>
References: <568936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568936/commits/625a5a59921f588308766dedcb5f2dab49cb4570
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/centrifugo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/centrifugo/package.nix b/pkgs/by-name/ce/centrifugo/package.nix
index 23510fcf85ee..cab1b47cf5ac 100644
--- a/pkgs/by-name/ce/centrifugo/package.nix
+++ b/pkgs/by-name/ce/centrifugo/package.nix
@@ -16,16 +16,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "centrifugo";
-  version = "6.9.6";
+  version = "6.9.7";
 
   src = fetchFromGitHub {
     owner = "centrifugal";
     repo = "centrifugo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Tx64oIRGVymqhMHZ8xv8axhAiENbMszna1uj9gdSteE=";
+    hash = "sha256-+1ewZmCl2oGmnzXTsBArAn0yHaVf9FQW0RHGr57tcAA=";
   };
 
-  vendorHash = "sha256-Ps9twv+q0looN4WHr4wYof1ri/Xy99M13zMpZDItLOQ=";
+  vendorHash = "sha256-n3SKNq3pJs67n1SRG0QAX0eU7lR00PUhKS5NhiV6UkY=";
 
   ldflags = [
     "-s"
