From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsinfo: 0.1.54 -> 0.1.72
Date: Tue, 10 Nov 2026 11:54:28 +0000
Message-ID: <586057.patch.4cb6c88662f8@nixpkgs.nixlore.dev>
In-Reply-To: <586057@nixpkgs.nixlore.dev>
References: <586057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586057/commits/4cb6c88662f8d7464bf53661a3a8809f8fb0bd8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlsinfo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tl/tlsinfo/package.nix b/pkgs/by-name/tl/tlsinfo/package.nix
index 38d37c46782f..edcc2b67f75a 100644
--- a/pkgs/by-name/tl/tlsinfo/package.nix
+++ b/pkgs/by-name/tl/tlsinfo/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tlsinfo";
-  version = "0.1.54";
+  version = "0.1.72";
 
   src = fetchFromGitHub {
     owner = "paepckehh";
     repo = "tlsinfo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RMmYlTcQaf1HrP+d5VttosHr5BrNwsbUst8AptpkFTs=";
+    hash = "sha256-Go9W/HzTF1EiMnCu/XfLgXhRxFh6y09Yg1UbL06GFTs=";
   };
 
-  vendorHash = "sha256-rUvveQ82WHtmiRNE/sKACami5YdGw4y4BEdnsfbwVW4=";
+  vendorHash = "sha256-V5hsBuZptx4Lf8rBDUcX4dDVEFCVo3EdETAdpuw8PeE=";
 
   ldflags = [
     "-s"
