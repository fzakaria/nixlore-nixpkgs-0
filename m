From: "Zachary Arnaise" <121795280+zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ly: add zacharyarnaise as maintainer
Date: Thu, 29 Jan 2026 12:06:17 +0000
Message-ID: <485030.patch.db84e0749afe@nixpkgs.nixlore.dev>
In-Reply-To: <485030@nixpkgs.nixlore.dev>
References: <485030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485030/commits/db84e0749afe7ab5e6d28ff39af827c51e35794c
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/ly/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
index 5119ca1660ad..cd600d8c080e 100644
--- a/pkgs/by-name/ly/ly/package.nix
+++ b/pkgs/by-name/ly/ly/package.nix
@@ -64,7 +64,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://codeberg.org/fairyglade/ly";
     license = lib.licenses.wtfpl;
     mainProgram = "ly";
-    maintainers = with lib.maintainers; [ yiyu ];
+    maintainers = with lib.maintainers; [
+      yiyu
+      zacharyarnaise
+    ];
     platforms = lib.platforms.unix;
   };
 })
