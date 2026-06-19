From: "Matei Dibu" <contact@mateidibu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niks3: build niks3-hook
Date: Fri, 19 Jun 2026 08:06:34 +0000
Message-ID: <533213.patch.aa607e84c35a@nixpkgs.nixlore.dev>
In-Reply-To: <533213@nixpkgs.nixlore.dev>
References: <533213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533213/commits/aa607e84c35a1fb4fca8c59d45e596fbbd61d120
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niks3/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/niks3/package.nix b/pkgs/by-name/ni/niks3/package.nix
index c085fd2fa609..cfe54c13d76f 100644
--- a/pkgs/by-name/ni/niks3/package.nix
+++ b/pkgs/by-name/ni/niks3/package.nix
@@ -21,6 +21,7 @@ buildGoModule (finalAttrs: {
 
   subPackages = [
     "cmd/niks3"
+    "cmd/niks3-hook"
     "cmd/niks3-server"
   ];
 
