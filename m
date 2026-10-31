From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zsh-autosuggestions: add starryreverie to maintainer list
Date: Sat, 31 Oct 2026 23:20:11 +0000
Message-ID: <581578.patch.f49d42c68bcc@nixpkgs.nixlore.dev>
In-Reply-To: <581578@nixpkgs.nixlore.dev>
References: <581578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581578/commits/f49d42c68bcc21ac4575c9c41208b03eac1e55ae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6965127013797bf1fe26cd55dda688132c507d55)
---
 pkgs/by-name/zs/zsh-autosuggestions/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsh-autosuggestions/package.nix b/pkgs/by-name/zs/zsh-autosuggestions/package.nix
index 4eafd01d2b21..2fb9f90f48cf 100644
--- a/pkgs/by-name/zs/zsh-autosuggestions/package.nix
+++ b/pkgs/by-name/zs/zsh-autosuggestions/package.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/zsh-users/zsh-autosuggestions";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.loskutov ];
+    maintainers = with lib.maintainers; [
+      loskutov
+      starryreverie
+    ];
   };
 })
