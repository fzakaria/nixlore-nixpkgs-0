From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/fonts: add Noto CJK to default fonts
Date: Mon, 18 May 2026 22:10:12 +0000
Message-ID: <521738.patch.27cae711e77c@nixpkgs.nixlore.dev>
In-Reply-To: <521738@nixpkgs.nixlore.dev>
References: <521738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521738/commits/27cae711e77c6cae384bd83100ff297d82466154
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/fonts/packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/fonts/packages.nix b/nixos/modules/config/fonts/packages.nix
index 0e4bf4a886a1..aca8a1af3ffc 100644
--- a/nixos/modules/config/fonts/packages.nix
+++ b/nixos/modules/config/fonts/packages.nix
@@ -47,6 +47,8 @@ in
         gyre-fonts # TrueType substitutes for standard PostScript fonts
         liberation_ttf
         unifont
+        noto-fonts-cjk-sans
+        noto-fonts-cjk-serif
         noto-fonts-color-emoji
       ]
     );
