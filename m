From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vsce: remove aaronjheng from maintainers
Date: Thu, 09 Oct 2025 03:36:08 +0000
Message-ID: <450158.patch.ed6c60790649@nixpkgs.nixlore.dev>
In-Reply-To: <450158@nixpkgs.nixlore.dev>
References: <450158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450158/commits/ed6c607906491fd4c537bc1568ac93f6f68de82a
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vsce/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/vs/vsce/package.nix b/pkgs/by-name/vs/vsce/package.nix
index 74816b748fd5..9fb128393e93 100644
--- a/pkgs/by-name/vs/vsce/package.nix
+++ b/pkgs/by-name/vs/vsce/package.nix
@@ -55,7 +55,6 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/microsoft/vscode-vsce";
     description = "Visual Studio Code Extension Manager";
     maintainers = with lib.maintainers; [
-      aaronjheng
       xiaoxiangmoe
     ];
     license = lib.licenses.mit;
