From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixosTests.nextcloud: init nextcloud 33
Date: Thu, 19 Feb 2026 15:45:31 +0000
Message-ID: <492137.patch.810b1f6e352c@nixpkgs.nixlore.dev>
In-Reply-To: <492137@nixpkgs.nixlore.dev>
References: <492137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492137/commits/810b1f6e352c5b1449655c5f1a56078ac781f555
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nextcloud/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index 72f7a28070b5..050aa4a30cef 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -144,5 +144,6 @@ listToAttrs (
   concatMap genTests [
     31
     32
+    33
   ]
 )
