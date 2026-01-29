From: "Zachary Arnaise" <121795280+zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ly: remove yiyu from maintainers
Date: Thu, 29 Jan 2026 12:06:18 +0000
Message-ID: <485030.patch.b9d7346a45db@nixpkgs.nixlore.dev>
In-Reply-To: <485030@nixpkgs.nixlore.dev>
References: <485030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485030/commits/b9d7346a45dba820daa03593936f6c3591a2ae75
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/485030#issuecomment-3831897163
---
 pkgs/by-name/ly/ly/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
index cd600d8c080e..cffd0d0aa0f4 100644
--- a/pkgs/by-name/ly/ly/package.nix
+++ b/pkgs/by-name/ly/ly/package.nix
@@ -65,7 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.wtfpl;
     mainProgram = "ly";
     maintainers = with lib.maintainers; [
-      yiyu
       zacharyarnaise
     ];
     platforms = lib.platforms.unix;
