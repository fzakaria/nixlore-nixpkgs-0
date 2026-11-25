From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pngquant: enable structuredAttrs
Date: Wed, 25 Nov 2026 17:07:34 +0000
Message-ID: <593166.patch.27c965cbc683@nixpkgs.nixlore.dev>
In-Reply-To: <593166@nixpkgs.nixlore.dev>
References: <593166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593166/commits/27c965cbc683364f3a4af5170139ad685a447770
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pngquant/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pn/pngquant/package.nix b/pkgs/by-name/pn/pngquant/package.nix
index 370fdeedd43f..711192a5ba23 100644
--- a/pkgs/by-name/pn/pngquant/package.nix
+++ b/pkgs/by-name/pn/pngquant/package.nix
@@ -12,6 +12,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pngquant";
   version = "3.0.3";
 
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "man"
