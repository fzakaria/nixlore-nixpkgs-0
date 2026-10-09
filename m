From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nugget-doom: add `keenanweaver` to maintainers
Date: Fri, 09 Oct 2026 21:48:58 +0000
Message-ID: <572264.patch.21bc5450ecf4@nixpkgs.nixlore.dev>
In-Reply-To: <572264@nixpkgs.nixlore.dev>
References: <572264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572264/commits/21bc5450ecf4a5e082988cf86a53c366844b6502
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nugget-doom/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nu/nugget-doom/package.nix b/pkgs/by-name/nu/nugget-doom/package.nix
index 954f66aaccf5..775093442237 100644
--- a/pkgs/by-name/nu/nugget-doom/package.nix
+++ b/pkgs/by-name/nu/nugget-doom/package.nix
@@ -69,6 +69,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/MrAlaux/Nugget-Doom";
     changelog = "https://github.com/MrAlaux/Nugget-Doom/releases/tag/nugget-doom-${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      bandithedoge
+      keenanweaver
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "nugget-doom";
   };
