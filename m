From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl-impersonate-chrome: add meta.changelog
Date: Sat, 11 Oct 2025 21:34:12 +0000
Message-ID: <451143.patch.d0f69b6bcd2a@nixpkgs.nixlore.dev>
In-Reply-To: <451143@nixpkgs.nixlore.dev>
References: <451143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451143/commits/d0f69b6bcd2a31c54df93391080da26aecd3882e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curl-impersonate/chrome/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/curl-impersonate/chrome/default.nix b/pkgs/by-name/cu/curl-impersonate/chrome/default.nix
index e5d699a68dd1..2eb2ae9dc09e 100644
--- a/pkgs/by-name/cu/curl-impersonate/chrome/default.nix
+++ b/pkgs/by-name/cu/curl-impersonate/chrome/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "lexiforest";
     repo = "curl-impersonate";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-tAQdTRGAOD2rpLZvoLQ2YL0wrohXEcmChMZBvYjsMhE=";
   };
 
@@ -193,6 +193,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = {
+    changelog = "https://github.com/lexiforest/curl-impersonate/releases/tag/${src.tag}";
     description = "Special build of curl that can impersonate Chrome & Firefox";
     homepage = "https://github.com/lexiforest/curl-impersonate";
     license = with lib.licenses; [
