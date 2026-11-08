From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitrise: 3.2.1 -> 3.4.1
Date: Sun, 08 Nov 2026 20:38:47 +0000
Message-ID: <585096.patch.787e07b7e52d@nixpkgs.nixlore.dev>
In-Reply-To: <585096@nixpkgs.nixlore.dev>
References: <585096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585096/commits/787e07b7e52d61404a27eabf84fa5b0b1933471a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitrise/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitrise/package.nix b/pkgs/by-name/bi/bitrise/package.nix
index 6dc937ba1244..0ab6a259d5b6 100644
--- a/pkgs/by-name/bi/bitrise/package.nix
+++ b/pkgs/by-name/bi/bitrise/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "bitrise";
-  version = "3.2.1";
+  version = "3.4.1";
 
   src = fetchFromGitHub {
     owner = "bitrise-io";
     repo = "bitrise";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-48bM+uGOMj3+oxWhI0AZ5Hd8MtPcXaIvoEXzTCFJUkY=";
+    hash = "sha256-FOsXXITDspp+ImWJ0Y/nttFqYuRIqd9cP/kN7Tps388=";
   };
 
   # many tests rely on writable $HOME/.bitrise and require network access
