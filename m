From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] liquibase: add agilesteel as maintainer
Date: Wed, 19 Aug 2026 23:28:12 +0000
Message-ID: <554516.patch.98e9e59004ed@nixpkgs.nixlore.dev>
In-Reply-To: <554516@nixpkgs.nixlore.dev>
References: <554516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554516/commits/98e9e59004ed5ed35162484e862960feeb824af7
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/by-name/li/liquibase/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liquibase/package.nix b/pkgs/by-name/li/liquibase/package.nix
index 4714f34a377d..6740e8eb4aee 100644
--- a/pkgs/by-name/li/liquibase/package.nix
+++ b/pkgs/by-name/li/liquibase/package.nix
@@ -96,7 +96,10 @@ stdenv.mkDerivation (finalAttrs: {
     # forbids competing products, so it is unfree by our definition; each
     # release additionally becomes Apache-2.0 two years after publication.
     license = lib.licenses.fsl11Asl20;
-    maintainers = with lib.maintainers; [ jsoo1 ];
+    maintainers = with lib.maintainers; [
+      agilesteel
+      jsoo1
+    ];
     platforms = with lib.platforms; unix;
   };
 })
