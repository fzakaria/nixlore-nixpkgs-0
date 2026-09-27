From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fribidi: specify meta.changelog
Date: Sun, 27 Sep 2026 08:18:49 +0000
Message-ID: <567373.patch.b231de7d5563@nixpkgs.nixlore.dev>
In-Reply-To: <567373@nixpkgs.nixlore.dev>
References: <567373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567373/commits/b231de7d5563d412a8d61ba49ee1ea11d8375ee6
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fribidi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/fribidi/package.nix b/pkgs/by-name/fr/fribidi/package.nix
index 2e751e25a0fa..5231148cdc5c 100644
--- a/pkgs/by-name/fr/fribidi/package.nix
+++ b/pkgs/by-name/fr/fribidi/package.nix
@@ -68,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/fribidi/fribidi";
+    changelog = "https://github.com/fribidi/fribidi/releases/tag/v${finalAttrs.version}";
     description = "GNU implementation of the Unicode Bidirectional Algorithm (bidi)";
     mainProgram = "fribidi";
     license = lib.licenses.lgpl21;
