From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jankyborders: add meta.changelog
Date: Thu, 14 May 2026 13:13:02 +0000
Message-ID: <520099.patch.6930b84a3af9@nixpkgs.nixlore.dev>
In-Reply-To: <520099@nixpkgs.nixlore.dev>
References: <520099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520099/commits/6930b84a3af911d749226b111e48f75d5e487c4f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jankyborders/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ja/jankyborders/package.nix b/pkgs/by-name/ja/jankyborders/package.nix
index 4db4dcf3efe0..2f1d00db1a54 100644
--- a/pkgs/by-name/ja/jankyborders/package.nix
+++ b/pkgs/by-name/ja/jankyborders/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Lightweight tool designed to add colored borders to user windows on macOS 14.0+";
     longDescription = "It enhances the user experience by visually highlighting the currently focused window without relying on the accessibility API, thereby being faster than comparable tools.";
     homepage = "https://github.com/FelixKratz/JankyBorders";
+    changelog = "https://github.com/FelixKratz/JankyBorders/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.gpl3;
     mainProgram = "borders";
     maintainers = with lib.maintainers; [ khaneliman ];
