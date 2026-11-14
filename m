From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/28] webkitgtk_{4_1,6_0}: add cpe information
Date: Sat, 14 Nov 2026 00:11:00 +0000
Message-ID: <587903.patch.0b19601a82df@nixpkgs.nixlore.dev>
In-Reply-To: <587903@nixpkgs.nixlore.dev>
References: <587903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587903/commits/0b19601a82df2384a353f5459c9b4be78e80a9f9
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webkitgtk_6_0/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/we/webkitgtk_6_0/package.nix b/pkgs/by-name/we/webkitgtk_6_0/package.nix
index 8c97e404a79f..5767aa478225 100644
--- a/pkgs/by-name/we/webkitgtk_6_0/package.nix
+++ b/pkgs/by-name/we/webkitgtk_6_0/package.nix
@@ -276,6 +276,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     mainProgram = "WebKitWebDriver";
     homepage = "https://webkitgtk.org/";
     license = lib.licenses.bsd2;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "webkitgtk" finalAttrs.version;
     pkgConfigModules =
       if lib.versionAtLeast abiVersion "6.0" then
         [
