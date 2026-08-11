From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expand-response-params: enable structuredAttrs
Date: Tue, 11 Aug 2026 12:12:36 +0000
Message-ID: <551464.patch.5bdb99646640@nixpkgs.nixlore.dev>
In-Reply-To: <551464@nixpkgs.nixlore.dev>
References: <551464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551464/commits/5bdb996466409cd5e10f36a313ce453bfecdb65a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expand-response-params/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ex/expand-response-params/package.nix b/pkgs/by-name/ex/expand-response-params/package.nix
index 83972f6ed97a..6e13e3046d61 100644
--- a/pkgs/by-name/ex/expand-response-params/package.nix
+++ b/pkgs/by-name/ex/expand-response-params/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation {
     mv expand-response-params${stdenv.hostPlatform.extensions.executable} $prefix/bin/
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Internal tool used by the nixpkgs wrapper scripts for processing response files";
     longDescription = ''
