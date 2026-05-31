From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] syntex: update source to resolve redirection
Date: Sun, 31 May 2026 23:46:12 +0000
Message-ID: <526549.patch.84914467e83a@nixpkgs.nixlore.dev>
In-Reply-To: <526549@nixpkgs.nixlore.dev>
References: <526549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526549/commits/84914467e83a26ac57cc1acc34f546851e7094a1
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syntex/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/syntex/package.nix b/pkgs/by-name/sy/syntex/package.nix
index faf7257de051..535717fea4ea 100644
--- a/pkgs/by-name/sy/syntex/package.nix
+++ b/pkgs/by-name/sy/syntex/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation {
   version = "0.0pre20160915";
   src = fetchFromGitHub {
     owner = "mxgmn";
-    repo = "SynTex";
+    repo = "TextureSynthesis";
     rev = "f499a7c8112be4a63eb44843ba72957c2c9a04db";
     sha256 = "13fz6frlxsdz8qq94fsvim27cd5klmdsax5109yxm9175vgvpa0a";
   };
@@ -31,6 +31,7 @@ stdenv.mkDerivation {
   buildInputs = [ mono ];
   meta = {
     description = "Texture synthesis from examples";
+    homepage = "https://github.com/mxgmn/TextureSynthesis";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.raskin ];
     platforms = lib.platforms.linux;
