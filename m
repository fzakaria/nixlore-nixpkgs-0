From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cups: enable `__structuredAttrs`
Date: Wed, 06 May 2026 12:34:25 +0000
Message-ID: <517297.patch.c50a72149120@nixpkgs.nixlore.dev>
In-Reply-To: <517297@nixpkgs.nixlore.dev>
References: <517297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517297/commits/c50a72149120e3fdbc4f351abec8c5a8376dd9cd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fc3d40744435510b2538f0c98d17892fbbbd510d)
---
 pkgs/by-name/cu/cups/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 9b52c3677adf..2cc362577711 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-AzlYcgS0+UKN0FkuswHewL+epuqNzl2WkNVr5YWrqS0=";
   };
 
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "lib"
