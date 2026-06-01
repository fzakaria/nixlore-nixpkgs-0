From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/fonts: add Noto CJK to default fonts
Date: Mon, 01 Jun 2026 23:16:07 +0000
Message-ID: <526923.patch.d8805b05b633@nixpkgs.nixlore.dev>
In-Reply-To: <526923@nixpkgs.nixlore.dev>
References: <526923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526923/commits/d8805b05b63392afe9d97030e7bf9a17f71475ec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 27cae711e77c6cae384bd83100ff297d82466154)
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
