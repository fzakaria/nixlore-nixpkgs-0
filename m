From: "Danny Solivan" <dark@nightconcept.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lefthook: add nightconcept as maintainer
Date: Fri, 17 Jul 2026 22:48:12 +0000
Message-ID: <543077.patch.a3aa0f75458a@nixpkgs.nixlore.dev>
In-Reply-To: <543077@nixpkgs.nixlore.dev>
References: <543077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543077/commits/a3aa0f75458a9c293c9625c4be756ea0a771497c
X-GitHub-Login: nightconcept
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lefthook/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lefthook/package.nix b/pkgs/by-name/le/lefthook/package.nix
index 99363cb56b44..454164119cd5 100644
--- a/pkgs/by-name/le/lefthook/package.nix
+++ b/pkgs/by-name/le/lefthook/package.nix
@@ -41,6 +41,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/evilmartians/lefthook/raw/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     mainProgram = "lefthook";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ nightconcept ];
   };
 })
