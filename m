From: "Ameer Taweel" <ameertaweel2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socket_wrapper: add ameer to maintainers
Date: Tue, 01 Dec 2026 06:45:12 +0000
Message-ID: <595975.patch.2718e713da1b@nixpkgs.nixlore.dev>
In-Reply-To: <595975@nixpkgs.nixlore.dev>
References: <595975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595975/commits/2718e713da1b6a463997aee4f7122820980935a2
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socket_wrapper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/so/socket_wrapper/package.nix b/pkgs/by-name/so/socket_wrapper/package.nix
index f6c92f047df9..89e08be61c3e 100644
--- a/pkgs/by-name/so/socket_wrapper/package.nix
+++ b/pkgs/by-name/so/socket_wrapper/package.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Library passing all socket communications through unix sockets";
     homepage = "https://git.samba.org/?p=socket_wrapper.git;a=summary;";
+    maintainers = [ lib.maintainers.ameer ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
   };
