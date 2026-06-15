From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tombi: add yvnth as maintainer
Date: Mon, 15 Jun 2026 22:14:54 +0000
Message-ID: <532104.patch.9011f88fe4d8@nixpkgs.nixlore.dev>
In-Reply-To: <532104@nixpkgs.nixlore.dev>
References: <532104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532104/commits/9011f88fe4d89ae0466c147e3f9c8f27245eb256
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tombi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/to/tombi/package.nix b/pkgs/by-name/to/tombi/package.nix
index 822be4dda1d9..b83b2178fbf9 100644
--- a/pkgs/by-name/to/tombi/package.nix
+++ b/pkgs/by-name/to/tombi/package.nix
@@ -55,6 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       faukah
       psibi
+      yvnth
     ];
     mainProgram = "tombi";
   };
