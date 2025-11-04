From: "Jean-Baptiste Giraudeau" <jb@giraudeau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/automx2: allow 'pop' as serverType
Date: Tue, 04 Nov 2025 16:19:48 +0000
Message-ID: <458518.patch.a3f573a48125@nixpkgs.nixlore.dev>
In-Reply-To: <458518@nixpkgs.nixlore.dev>
References: <458518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458518/commits/a3f573a48125957daddb2de8b0a63338ac51a8b6
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/automx2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
index 5bfca79206c6..d8bce49cd2e5 100644
--- a/nixos/modules/services/mail/automx2.nix
+++ b/nixos/modules/services/mail/automx2.nix
@@ -17,7 +17,7 @@ let
         false
       else if !lib.types.str.check x.type then
         false
-      else if x.type != "imap" && x.type != "smtp" then
+      else if x.type != "imap" && x.type != "smtp" && x.type != "pop" then
         false
       else if !lib.types.str.check x.name then
         false
