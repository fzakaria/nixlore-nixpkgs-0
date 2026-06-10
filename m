From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/tests/nextcloud: init 34.0.0
Date: Wed, 10 Jun 2026 09:22:36 +0000
Message-ID: <530277.patch.a7f8eb5474fc@nixpkgs.nixlore.dev>
In-Reply-To: <530277@nixpkgs.nixlore.dev>
References: <530277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530277/commits/a7f8eb5474fc2c15aaba11808a58c17623c19b25
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nextcloud/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index 9a3785f89627..2cb226e353da 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -149,5 +149,6 @@ listToAttrs (
   concatMap genTests [
     32
     33
+    34
   ]
 )
