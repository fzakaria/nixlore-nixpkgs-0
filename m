From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] ruri: fix homepage
Date: Sat, 26 Sep 2026 10:20:44 +0000
Message-ID: <567133.patch.1e2d73b1a9ba@nixpkgs.nixlore.dev>
In-Reply-To: <567133@nixpkgs.nixlore.dev>
References: <567133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567133/commits/1e2d73b1a9ba5eac3a29e40fc101ad4b8eecb59e
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruri/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/ruri/package.nix b/pkgs/by-name/ru/ruri/package.nix
index d9908eab4453..b020df5e0176 100644
--- a/pkgs/by-name/ru/ruri/package.nix
+++ b/pkgs/by-name/ru/ruri/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Self-contained Linux container implementation";
-    homepage = "https://wiki.crack.moe/ruri";
+    homepage = "https://ruri.zip";
     downloadPage = "https://github.com/RuriOSS/ruri";
     changelog = "https://github.com/RuriOSS/ruri/releases/tag/${finalAttrs.src.tag}";
     mainProgram = "ruri";
