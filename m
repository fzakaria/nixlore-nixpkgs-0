From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kanshi: add aleksana to maintainers
Date: Fri, 25 Jul 2025 14:58:25 +0000
Message-ID: <428367.patch.8af1e1b6b2c9@nixpkgs.nixlore.dev>
In-Reply-To: <428367@nixpkgs.nixlore.dev>
References: <428367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428367/commits/8af1e1b6b2c9581c9b417472da0d29832c316458
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanshi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ka/kanshi/package.nix b/pkgs/by-name/ka/kanshi/package.nix
index 5a9e5b295499..f0aca5ea07ef 100644
--- a/pkgs/by-name/ka/kanshi/package.nix
+++ b/pkgs/by-name/ka/kanshi/package.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       balsoft
       danielbarter
+      aleksana
     ];
     platforms = lib.platforms.linux;
   };
