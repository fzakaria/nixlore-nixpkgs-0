From: "wrench-exile-legacy" <user@wrench-exile-legacy.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mailspring: add wrench-exile-legacy as a maintainer
Date: Tue, 12 May 2026 14:35:23 +0000
Message-ID: <519449.patch.b707a4a2f8b5@nixpkgs.nixlore.dev>
In-Reply-To: <519449@nixpkgs.nixlore.dev>
References: <519449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519449/commits/b707a4a2f8b561d152c9726fe119f623f6120f02
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailspring/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mailspring/package.nix b/pkgs/by-name/ma/mailspring/package.nix
index 7fe0f0b0c4ba..368ce147f253 100644
--- a/pkgs/by-name/ma/mailspring/package.nix
+++ b/pkgs/by-name/ma/mailspring/package.nix
@@ -17,7 +17,10 @@ let
       Mailspring's sync engine runs locally, but its source is not open.
     '';
     mainProgram = "mailspring";
-    maintainers = with lib.maintainers; [ toschmidt ];
+    maintainers = with lib.maintainers; [
+      toschmidt
+      wrench-exile-legacy
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-darwin"
