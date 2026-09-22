From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] herdr: add agilesteel as maintainer
Date: Tue, 22 Sep 2026 17:11:23 +0000
Message-ID: <565933.patch.d448cc822d5b@nixpkgs.nixlore.dev>
In-Reply-To: <565933@nixpkgs.nixlore.dev>
References: <565933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565933/commits/d448cc822d5b160f84d4f82c3a620711f8cd09fd
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/herdr/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
index 04ef0b24bfac..db8d11a54a03 100644
--- a/pkgs/by-name/he/herdr/package.nix
+++ b/pkgs/by-name/he/herdr/package.nix
@@ -80,8 +80,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/herdrdev/herdr/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      kevinpita
+      agilesteel
       faukah
+      kevinpita
     ];
     mainProgram = "herdr";
     platforms = lib.platforms.unix;
