From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stremio-linux-shell: improve `meta`
Date: Tue, 23 Jun 2026 19:21:01 +0000
Message-ID: <534711.patch.d50a0fb98860@nixpkgs.nixlore.dev>
In-Reply-To: <534711@nixpkgs.nixlore.dev>
References: <534711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534711/commits/d50a0fb988607b05bde3051083299eca0ee1c34a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stremio-linux-shell/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
index 17ded49ee4a1..2ef8b4b9edbd 100644
--- a/pkgs/by-name/st/stremio-linux-shell/package.nix
+++ b/pkgs/by-name/st/stremio-linux-shell/package.nix
@@ -95,8 +95,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   meta = {
-    description = "Modern media center that gives you the freedom to watch everything you want";
+    description = "Client for Stremio on Linux";
     homepage = "https://www.stremio.com/";
+    downloadPage = "https://github.com/Stremio/stremio-linux-shell";
+    changelog = "https://github.com/Stremio/stremio-linux-shell/releases/tag/${finalAttrs.src.tag}";
     license =
       with lib.licenses;
       AND [
