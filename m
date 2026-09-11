From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] texpresso: add meta.changelog
Date: Fri, 11 Sep 2026 02:08:28 +0000
Message-ID: <562080.patch.da78d5dfd911@nixpkgs.nixlore.dev>
In-Reply-To: <562080@nixpkgs.nixlore.dev>
References: <562080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562080/commits/da78d5dfd9110b4bdb6bb56ce63e92a3c271abe6
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texpresso/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/texpresso/package.nix b/pkgs/by-name/te/texpresso/package.nix
index 2c32349267cb..084b8a791b86 100644
--- a/pkgs/by-name/te/texpresso/package.nix
+++ b/pkgs/by-name/te/texpresso/package.nix
@@ -83,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     inherit (finalAttrs.src.meta) homepage;
     description = "Live rendering and error reporting for LaTeX";
+    changelog = "https://github.com/let-def/texpresso/blob/main/CHANGELOG.md";
     mainProgram = "texpresso";
     maintainers = with lib.maintainers; [
       nickhu
