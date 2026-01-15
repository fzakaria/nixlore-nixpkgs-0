From: =?utf-8?q?Jean-Fran=C3=A7ois_Dessureault?= <6100619+JeffDess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openconnect: add jeffdess as maintainer
Date: Thu, 15 Jan 2026 13:39:53 +0000
Message-ID: <480375.patch.1a334aaf9976@nixpkgs.nixlore.dev>
In-Reply-To: <480375@nixpkgs.nixlore.dev>
References: <480375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480375/commits/1a334aaf99767306fe74858e48959c427dfd3333
X-GitHub-Login: JeffDess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openconnect/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openconnect/package.nix b/pkgs/by-name/op/openconnect/package.nix
index ac1ccc97c31d..03669be609bf 100644
--- a/pkgs/by-name/op/openconnect/package.nix
+++ b/pkgs/by-name/op/openconnect/package.nix
@@ -73,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       tricktron
       pentane
+      jeffdess
     ];
     platforms = lib.platforms.unix;
     mainProgram = "openconnect";
