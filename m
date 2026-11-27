From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] phpPackages.psalm: add piotrkwiecinski as maintainer
Date: Fri, 27 Nov 2026 15:22:29 +0000
Message-ID: <594224.patch.865ef5d84159@nixpkgs.nixlore.dev>
In-Reply-To: <594224@nixpkgs.nixlore.dev>
References: <594224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594224/commits/865ef5d84159d6c68c66a92b357de5d54dc4c966
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c45a59973b33749fc8d7d4f0849f3e79f02cdb4a)
---
 pkgs/development/php-packages/psalm/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/psalm/default.nix b/pkgs/development/php-packages/psalm/default.nix
index 991ff88a9fec..561ed80044ad 100644
--- a/pkgs/development/php-packages/psalm/default.nix
+++ b/pkgs/development/php-packages/psalm/default.nix
@@ -49,6 +49,9 @@ php.buildComposerProject2 (finalAttrs: {
     homepage = "https://github.com/vimeo/psalm";
     license = lib.licenses.mit;
     mainProgram = "psalm";
-    maintainers = [ lib.maintainers.patka ];
+    maintainers = with lib.maintainers; [
+      patka
+      piotrkwiecinski
+    ];
   };
 })
