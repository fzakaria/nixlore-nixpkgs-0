From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmap: set meta.mainProgram
Date: Sun, 30 Aug 2026 02:40:59 +0000
Message-ID: <557887.patch.525d82fff856@nixpkgs.nixlore.dev>
In-Reply-To: <557887@nixpkgs.nixlore.dev>
References: <557887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557887/commits/525d82fff856a733e0174f31aca2d090ece76978
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmap/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nm/nmap/package.nix b/pkgs/by-name/nm/nmap/package.nix
index 296f4dd4efc6..551259efdc48 100644
--- a/pkgs/by-name/nm/nmap/package.nix
+++ b/pkgs/by-name/nm/nmap/package.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://nmap.org/changelog.html#${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.all;
+    mainProgram = "nmap";
     maintainers = with lib.maintainers; [
       thoughtpolice
       fpletz
