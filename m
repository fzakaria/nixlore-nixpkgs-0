From: "Michal Atlas" <me+git@michal-atlas.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] abc-verifier: 0.62 -> 0.64
Date: Fri, 08 May 2026 16:00:31 +0000
Message-ID: <518119.patch.cedf35021464@nixpkgs.nixlore.dev>
In-Reply-To: <518119@nixpkgs.nixlore.dev>
References: <518119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518119/commits/cedf350214642341f0269dc45c5997b0ab357e91
X-GitHub-Login: Michal-Atlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abc-verifier/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ab/abc-verifier/package.nix b/pkgs/by-name/ab/abc-verifier/package.nix
index 45ea406539aa..ac8c729705fb 100644
--- a/pkgs/by-name/ab/abc-verifier/package.nix
+++ b/pkgs/by-name/ab/abc-verifier/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "abc-verifier";
-  version = "0.62";
+  version = "0.64";
 
   src = fetchFromGitHub {
     owner = "yosyshq";
