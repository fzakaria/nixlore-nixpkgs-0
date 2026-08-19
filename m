From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokemmo-installer: mark as broken
Date: Wed, 19 Aug 2026 18:30:07 +0000
Message-ID: <554399.patch.d4e532448e45@nixpkgs.nixlore.dev>
In-Reply-To: <554399@nixpkgs.nixlore.dev>
References: <554399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554399/commits/d4e532448e45582212d5d311d49786d8313cf050
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokemmo-installer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/pokemmo-installer/package.nix b/pkgs/by-name/po/pokemmo-installer/package.nix
index 3a57de350668..d34ce9595d4f 100644
--- a/pkgs/by-name/po/pokemmo-installer/package.nix
+++ b/pkgs/by-name/po/pokemmo-installer/package.nix
@@ -69,5 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ kira-bruneau ];
     platforms = lib.platforms.linux;
     mainProgram = "pokemmo-installer";
+    broken = true;
   };
 })
