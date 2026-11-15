From: "TheBlueGuy7" <bartalis.hunor17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osu-lazer, osu-lazer-bin: add sployt as maintainer
Date: Sun, 15 Nov 2026 15:42:45 +0000
Message-ID: <588640.patch.78c9fa97c8d1@nixpkgs.nixlore.dev>
In-Reply-To: <588640@nixpkgs.nixlore.dev>
References: <588640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588640/commits/78c9fa97c8d1ae54f2139135eec7ddc251689ee8
X-GitHub-Login: theblueguy7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osu-lazer-bin/package.nix | 1 +
 pkgs/by-name/os/osu-lazer/package.nix     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/os/osu-lazer-bin/package.nix b/pkgs/by-name/os/osu-lazer-bin/package.nix
index 8aeda1cf114a..13a4feaf3567 100644
--- a/pkgs/by-name/os/osu-lazer-bin/package.nix
+++ b/pkgs/by-name/os/osu-lazer-bin/package.nix
@@ -38,6 +38,7 @@ let
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
       gepbird
+      sployt
       stepbrobd
       Guanran928
     ];
diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index 44c44adaccf3..7722bf86dc27 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -115,6 +115,7 @@ buildDotnetModule (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       gepbird
+      sployt
       thiagokokada
       Guanran928
     ];
