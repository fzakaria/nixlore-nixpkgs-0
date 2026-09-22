From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] embedxpl: 3.8.8 -> 3.9.0
Date: Tue, 22 Sep 2026 22:30:49 +0000
Message-ID: <566023.patch.95c6ee23fd55@nixpkgs.nixlore.dev>
In-Reply-To: <566023@nixpkgs.nixlore.dev>
References: <566023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566023/commits/95c6ee23fd55ac9a37b47269e28bb2fffd311fad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/embedxpl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/embedxpl/package.nix b/pkgs/by-name/em/embedxpl/package.nix
index 71069e1fa840..490a219cd3f1 100644
--- a/pkgs/by-name/em/embedxpl/package.nix
+++ b/pkgs/by-name/em/embedxpl/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "embedxpl";
-  version = "3.8.8";
+  version = "3.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mrhenrike";
     repo = "EmbedXPL-Forge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L3gY2wna1V7nF/vGwr1hzq8WeQxTTsvgKMAatVUKZ9E=";
+    hash = "sha256-J3cLMzHvrfPkzyLmX65CHqlFqM6h/Vp6sFY9bBE1eIc=";
   };
 
   __structuredAttrs = true;
