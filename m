From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vsh: 0.13.0 -> 0.14.0
Date: Sat, 16 Aug 2025 18:53:43 +0000
Message-ID: <434290.patch.17d44f8b399e@nixpkgs.nixlore.dev>
In-Reply-To: <434290@nixpkgs.nixlore.dev>
References: <434290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434290/commits/17d44f8b399e2e322b352c32eb3bb6ffc27eea98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vsh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vs/vsh/package.nix b/pkgs/by-name/vs/vsh/package.nix
index a5fce89e1c4c..af82e1a872d0 100644
--- a/pkgs/by-name/vs/vsh/package.nix
+++ b/pkgs/by-name/vs/vsh/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "vsh";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "fishi0x01";
     repo = "vsh";
     rev = "v${version}";
-    sha256 = "083rqca4gx9lmzkc9rl453zqmspbpn0h2vajkrjjcwk96km7064f";
+    sha256 = "sha256-rYltOLDmrRc3KsxR5MmpZqf+loAs1KEdPndpnhqkBDM=";
   };
 
   # vendor directory is part of repository
