From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cups: enable `strictDeps`
Date: Wed, 06 May 2026 12:34:26 +0000
Message-ID: <517297.patch.d0f98b6468d7@nixpkgs.nixlore.dev>
In-Reply-To: <517297@nixpkgs.nixlore.dev>
References: <517297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517297/commits/d0f98b6468d703c4abd79b56abdb4b3de6556188
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 996cb7716a290b80edcf93b0a390a3414ca98b02)
---
 pkgs/by-name/cu/cups/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 2cc362577711..c0d197bf9393 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   outputs = [
     "out"
