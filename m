From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] markdownlint-cli2: add anthonyroussel to maintainers
Date: Thu, 15 Jan 2026 18:43:44 +0000
Message-ID: <480446.patch.51dbb7b79ae6@nixpkgs.nixlore.dev>
In-Reply-To: <480446@nixpkgs.nixlore.dev>
References: <480446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480446/commits/51dbb7b79ae60ab3e25fbe62064d5a21c390593a
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markdownlint-cli2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/markdownlint-cli2/package.nix b/pkgs/by-name/ma/markdownlint-cli2/package.nix
index 3c4bbda2e511..8ff98716372c 100644
--- a/pkgs/by-name/ma/markdownlint-cli2/package.nix
+++ b/pkgs/by-name/ma/markdownlint-cli2/package.nix
@@ -43,7 +43,10 @@ buildNpmPackage rec {
     description = "Fast, flexible, configuration-based command-line interface for linting Markdown/CommonMark files with the markdownlint library";
     homepage = "https://github.com/DavidAnson/markdownlint-cli2";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ natsukium ];
+    maintainers = with lib.maintainers; [
+      anthonyroussel
+      natsukium
+    ];
     mainProgram = "markdownlint-cli2";
   };
 }
