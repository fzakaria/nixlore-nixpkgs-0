From: "Tan Siewert" <tan@siewert.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] changelogger: remove sinuscosinustan from maintainers
Date: Sat, 10 Jan 2026 12:49:48 +0000
Message-ID: <478726.patch.6479ee3ef5ea@nixpkgs.nixlore.dev>
In-Reply-To: <478726@nixpkgs.nixlore.dev>
References: <478726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478726/commits/6479ee3ef5eaa8c39333cc779963ed4dc64e3565
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d31b18ecc92482f5d69025e68539c0ba9aa8629)
---
 pkgs/by-name/ch/changelogger/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/changelogger/package.nix b/pkgs/by-name/ch/changelogger/package.nix
index 74f1680b478d..8327dcff00f9 100644
--- a/pkgs/by-name/ch/changelogger/package.nix
+++ b/pkgs/by-name/ch/changelogger/package.nix
@@ -40,7 +40,7 @@ buildGoModule rec {
     homepage = "https://github.com/MarkusFreitag/changelogger";
     changelog = "https://github.com/MarkusFreitag/changelogger/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tomsiewert ];
+    maintainers = [ ];
     mainProgram = "changelogger";
   };
 }
