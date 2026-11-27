From: "MaxCan-Code" <35848843+MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] ngn-k: meta.mainProgram = "k"
Date: Fri, 27 Nov 2026 17:33:23 +0000
Message-ID: <594272.patch.cfee93f1f24a@nixpkgs.nixlore.dev>
In-Reply-To: <594272@nixpkgs.nixlore.dev>
References: <594272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594272/commits/cfee93f1f24aae3eb4c938b8b00e6ff99a021eea
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngn-k/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
index 0ce094500514..f4d026e4e144 100644
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simple fast vector programming language";
     homepage = "https://codeberg.org/ngn/k";
     license = lib.licenses.agpl3Only;
+    mainProgram = "k";
     maintainers = [ lib.maintainers.sternenseemann ];
     platforms = lib.platforms.linux ++ lib.platforms.freebsd;
   };
