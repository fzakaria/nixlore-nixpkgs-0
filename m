From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pretender: modernize
Date: Fri, 03 Jul 2026 13:53:14 +0000
Message-ID: <538124.patch.be696e37b1b5@nixpkgs.nixlore.dev>
In-Reply-To: <538124@nixpkgs.nixlore.dev>
References: <538124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538124/commits/be696e37b1b5812445e40a797951c4a64c134299
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretender/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/pretender/package.nix b/pkgs/by-name/pr/pretender/package.nix
index eed1b1d3055c..dcca12594a65 100644
--- a/pkgs/by-name/pr/pretender/package.nix
+++ b/pkgs/by-name/pr/pretender/package.nix
@@ -22,10 +22,10 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Tool for handling machine-in-the-middle tasks";
-    mainProgram = "pretender";
     homepage = "https://github.com/RedTeamPentesting/pretender";
-    changelog = "https://github.com/RedTeamPentesting/pretender/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [ mit ];
+    changelog = "https://github.com/RedTeamPentesting/pretender/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pretender";
   };
 })
