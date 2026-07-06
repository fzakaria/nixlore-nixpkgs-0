From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] leetcode-cli: add ethancedwards8 as maintainer
Date: Mon, 06 Jul 2026 09:11:57 +0000
Message-ID: <538915.patch.7ce5d9fd35e4@nixpkgs.nixlore.dev>
In-Reply-To: <538915@nixpkgs.nixlore.dev>
References: <538915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538915/commits/7ce5d9fd35e44b4f4517c61f1de016fe047cf9b5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/le/leetcode-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/leetcode-cli/package.nix b/pkgs/by-name/le/leetcode-cli/package.nix
index 6fdba827b305..7a58b67ab32c 100644
--- a/pkgs/by-name/le/leetcode-cli/package.nix
+++ b/pkgs/by-name/le/leetcode-cli/package.nix
@@ -52,7 +52,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Leetcode CLI utility";
     homepage = "https://github.com/clearloop/leetcode-cli";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ congee ];
+    maintainers = with lib.maintainers; [
+      congee
+      ethancedwards8
+    ];
     mainProgram = "leetcode";
   };
 })
