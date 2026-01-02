From: "Tan Siewert" <tan@siewert.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] changelogger: remove sinuscosinustan from maintainers
Date: Fri, 02 Jan 2026 21:21:11 +0000
Message-ID: <476373.patch.9d31b18ecc92@nixpkgs.nixlore.dev>
In-Reply-To: <476373@nixpkgs.nixlore.dev>
References: <476373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476373/commits/9d31b18ecc92482f5d69025e68539c0ba9aa8629
X-GitHub-Login: sinuscosinustan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
