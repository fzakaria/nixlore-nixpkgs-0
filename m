From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weaviate: update homepage
Date: Mon, 02 Feb 2026 09:34:42 +0000
Message-ID: <486212.patch.adcd6a1a115a@nixpkgs.nixlore.dev>
In-Reply-To: <486212@nixpkgs.nixlore.dev>
References: <486212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486212/commits/adcd6a1a115ac46d3df7c8597d238c4aa2060176
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weaviate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/weaviate/package.nix b/pkgs/by-name/we/weaviate/package.nix
index 56c5a4662e09..fffd05e8ec39 100644
--- a/pkgs/by-name/we/weaviate/package.nix
+++ b/pkgs/by-name/we/weaviate/package.nix
@@ -31,7 +31,7 @@ buildGoModule rec {
 
   meta = {
     description = "ML-first vector search engine";
-    homepage = "https://github.com/semi-technologies/weaviate";
+    homepage = "https://github.com/weaviate/weaviate";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ dit7ya ];
   };
