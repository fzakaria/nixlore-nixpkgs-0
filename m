From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harfbuzz: add cobalt to maintainers
Date: Tue, 07 Oct 2025 08:06:08 +0000
Message-ID: <449401.patch.6c438cc1f7df@nixpkgs.nixlore.dev>
In-Reply-To: <449401@nixpkgs.nixlore.dev>
References: <449401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449401/commits/6c438cc1f7dfb5d36523a150544eb5376cae85b1
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will try to cover {aarch64,x86_64}-linux and regular updates
---
 pkgs/by-name/ha/harfbuzz/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/harfbuzz/package.nix b/pkgs/by-name/ha/harfbuzz/package.nix
index cf7198d79132..ba93bacf59a1 100644
--- a/pkgs/by-name/ha/harfbuzz/package.nix
+++ b/pkgs/by-name/ha/harfbuzz/package.nix
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "OpenType text shaping engine";
     homepage = "https://harfbuzz.github.io/";
     changelog = "https://github.com/harfbuzz/harfbuzz/raw/${finalAttrs.version}/NEWS";
-    maintainers = [ ];
+    maintainers = [ maintainers.cobalt ];
     license = licenses.mit;
     platforms = platforms.unix ++ platforms.windows;
     pkgConfigModules = [
