From: "Issai H" <git@issai.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] filen-desktop: pin to electron_43
Date: Tue, 08 Dec 2026 03:50:07 +0000
Message-ID: <599058.patch.1f47d4616abc@nixpkgs.nixlore.dev>
In-Reply-To: <599058@nixpkgs.nixlore.dev>
References: <599058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599058/commits/1f47d4616abc76b845eb2f12d6c665a4269967e3
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filen-desktop/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
index eec76b5634f3..96a98eedcef9 100644
--- a/pkgs/by-name/fi/filen-desktop/package.nix
+++ b/pkgs/by-name/fi/filen-desktop/package.nix
@@ -6,7 +6,7 @@
   makeDesktopItem,
   copyDesktopItems,
   makeWrapper,
-  electron,
+  electron_43,
   libicns,
   pkg-config,
   pixman,
@@ -21,6 +21,7 @@ let
   appName = "Filen";
   rcloneArch = if stdenv.hostPlatform.isAarch64 then "arm64" else "amd64";
   rcloneOs = if stdenv.hostPlatform.isDarwin then "osx" else "linux";
+  electron = electron_43;
 
   desktopItem = makeDesktopItem {
     name = packageName;
