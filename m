From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyrefly: add maintainer evanwporter
Date: Mon, 26 Oct 2026 11:37:27 +0000
Message-ID: <579185.patch.cbc7123713db@nixpkgs.nixlore.dev>
In-Reply-To: <579185@nixpkgs.nixlore.dev>
References: <579185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579185/commits/cbc7123713db8088f7ae4361e9ac4de67c835429
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyrefly/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
index 5c9fa100933b..8c252fd2983d 100644
--- a/pkgs/by-name/py/pyrefly/package.nix
+++ b/pkgs/by-name/py/pyrefly/package.nix
@@ -57,6 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       cybardev
       QuiNzX
+      evanwporter
     ];
   };
 })
