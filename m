From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqruff: add pyrox0 to maintainers
Date: Sun, 11 Jan 2026 04:13:42 +0000
Message-ID: <478917.patch.0d840148ab03@nixpkgs.nixlore.dev>
In-Reply-To: <478917@nixpkgs.nixlore.dev>
References: <478917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478917/commits/0d840148ab03e074dd5548c5d7f72ce55e65f8e2
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqruff/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/sqruff/package.nix b/pkgs/by-name/sq/sqruff/package.nix
index e8783e40afd9..f35aae3e0537 100644
--- a/pkgs/by-name/sq/sqruff/package.nix
+++ b/pkgs/by-name/sq/sqruff/package.nix
@@ -54,6 +54,9 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/quarylabs/sqruff/releases/tag/${version}";
     license = lib.licenses.asl20;
     mainProgram = "sqruff";
-    maintainers = with lib.maintainers; [ hasnep ];
+    maintainers = with lib.maintainers; [
+      hasnep
+      pyrox0
+    ];
   };
 }
