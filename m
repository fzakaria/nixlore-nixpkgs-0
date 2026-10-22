From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zsh-autosuggestions: add starryreverie to maintainer list
Date: Thu, 22 Oct 2026 11:33:30 +0000
Message-ID: <577295.patch.696512701379@nixpkgs.nixlore.dev>
In-Reply-To: <577295@nixpkgs.nixlore.dev>
References: <577295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577295/commits/6965127013797bf1fe26cd55dda688132c507d55
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
