From: "encode42" <me@encode42.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modrinth-app,modrinth-app-unwrapped: add encode42 as maintainer
Date: Sat, 24 Jan 2026 03:01:46 +0000
Message-ID: <483254.patch.ed827a0d5b0a@nixpkgs.nixlore.dev>
In-Reply-To: <483254@nixpkgs.nixlore.dev>
References: <483254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483254/commits/ed827a0d5b0a1f0461eefe3cdbc5ce994b6e0e7e
X-GitHub-Login: encode42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modrinth-app-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
index e0ec4649c622..a0ccf8aff638 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -163,6 +163,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       getchoo
       hythera
+      encode42
     ];
     mainProgram = "ModrinthApp";
     platforms = with lib.platforms; linux ++ darwin;
