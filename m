From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/63] pop-launcher: adopt by NixOS/cosmic
Date: Sun, 07 Sep 2025 14:19:50 +0000
Message-ID: <440950.patch.997975b237c2@nixpkgs.nixlore.dev>
In-Reply-To: <440950@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950/commits/997975b237c2ae63c710d91b4053921fe88e26dd
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pop-launcher/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/pop-launcher/package.nix b/pkgs/by-name/po/pop-launcher/package.nix
index a264177877b2..6ea7eea7ae40 100644
--- a/pkgs/by-name/po/pop-launcher/package.nix
+++ b/pkgs/by-name/po/pop-launcher/package.nix
@@ -73,5 +73,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.mpl20;
     maintainers = with maintainers; [ samhug ];
     mainProgram = "pop-launcher";
+    teams = [ teams.cosmic ];
   };
 }
