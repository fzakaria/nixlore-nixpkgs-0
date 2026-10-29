From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] zsh-vi-mode: add starryreverie to maintainer list
Date: Thu, 29 Oct 2026 01:02:27 +0000
Message-ID: <580329.patch.82cf66b4e39e@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/82cf66b4e39e181980ab98916157cd91d84eaf19
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 85777734f608e0b922bdabf04a5cf98f91f26b5c)
---
 pkgs/by-name/zs/zsh-vi-mode/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsh-vi-mode/package.nix b/pkgs/by-name/zs/zsh-vi-mode/package.nix
index 41c8e00dc9e3..37575a88b1bc 100644
--- a/pkgs/by-name/zs/zsh-vi-mode/package.nix
+++ b/pkgs/by-name/zs/zsh-vi-mode/package.nix
@@ -27,7 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/jeffreytse/zsh-vi-mode";
     license = lib.licenses.mit;
     description = "Better and friendly vi(vim) mode plugin for ZSH";
-    maintainers = with lib.maintainers; [ kyleondy ];
+    maintainers = with lib.maintainers; [
+      kyleondy
+      starryreverie
+    ];
     platforms = lib.platforms.all;
   };
 })
