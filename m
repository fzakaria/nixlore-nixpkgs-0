From: "valankar" <31250800+valankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Correct statement on PostgresSQL version change
Date: Tue, 08 Dec 2026 14:37:17 +0000
Message-ID: <599360.patch.26663f208010@nixpkgs.nixlore.dev>
In-Reply-To: <599360@nixpkgs.nixlore.dev>
References: <599360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599360/commits/26663f208010d143c3cdb54d277eba35350984c2
X-GitHub-Login: valankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/config-file.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/config-file.section.md b/nixos/doc/manual/configuration/config-file.section.md
index 15e263516995..772dcca09781 100644
--- a/nixos/doc/manual/configuration/config-file.section.md
+++ b/nixos/doc/manual/configuration/config-file.section.md
@@ -189,6 +189,6 @@ Packages
     ```
 
     The latter option definition changes the default PostgreSQL package
-    used by NixOS's PostgreSQL service to 14.x. For more information on
+    used by NixOS's PostgreSQL service to 18.x. For more information on
     packages, including how to add new ones, see
     [](#sec-custom-packages).
