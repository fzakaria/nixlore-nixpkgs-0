From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] radicle-httpd: add defelo as maintainer
Date: Fri, 09 Jan 2026 10:05:52 +0000
Message-ID: <478349.patch.6ad02484888d@nixpkgs.nixlore.dev>
In-Reply-To: <478349@nixpkgs.nixlore.dev>
References: <478349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478349/commits/6ad02484888daf7e5eeb519411ed6f88406f2216
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b5e15007cf3bbfa48c27fde517301a8e66ec00b6)
---
 pkgs/by-name/ra/radicle-httpd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
index 490120aa2580..1db4bcd36534 100644
--- a/pkgs/by-name/ra/radicle-httpd/package.nix
+++ b/pkgs/by-name/ra/radicle-httpd/package.nix
@@ -89,6 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       gador
       lorenzleutgeb
+      defelo
     ];
     mainProgram = "radicle-httpd";
   };
