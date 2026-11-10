From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] go-migrate: adopt
Date: Tue, 10 Nov 2026 02:55:44 +0000
Message-ID: <585881.patch.5e4cd13fa1f2@nixpkgs.nixlore.dev>
In-Reply-To: <585881@nixpkgs.nixlore.dev>
References: <585881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585881/commits/5e4cd13fa1f2aed2945c6dc4a3d01a839a3add0b
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-migrate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-migrate/package.nix b/pkgs/by-name/go/go-migrate/package.nix
index 8bd6d669f9e3..dcda32ea49c0 100644
--- a/pkgs/by-name/go/go-migrate/package.nix
+++ b/pkgs/by-name/go/go-migrate/package.nix
@@ -57,7 +57,7 @@ buildGoModule (finalAttrs: {
   meta = {
     homepage = "https://github.com/golang-migrate/migrate";
     description = "Database migrations. CLI and Golang library";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kleinbem ];
     license = lib.licenses.mit;
     mainProgram = "migrate";
   };
