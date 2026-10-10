From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envoy-bin: 1.39.1 -> 1.39.3
Date: Sat, 10 Oct 2026 20:01:55 +0000
Message-ID: <572583.patch.b4238a3087d2@nixpkgs.nixlore.dev>
In-Reply-To: <572583@nixpkgs.nixlore.dev>
References: <572583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572583/commits/b4238a3087d2220301298547f98ca76b26caec62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envoy-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envoy-bin/package.nix b/pkgs/by-name/en/envoy-bin/package.nix
index 83dc36f6cc5d..31fe3149042d 100644
--- a/pkgs/by-name/en/envoy-bin/package.nix
+++ b/pkgs/by-name/en/envoy-bin/package.nix
@@ -7,7 +7,7 @@
   versionCheckHook,
 }:
 let
-  version = "1.39.1";
+  version = "1.39.3";
   inherit (stdenvNoCC.hostPlatform) system;
   throwSystem = throw "envoy-bin is not available for ${system}.";
 
@@ -20,8 +20,8 @@ let
 
   hash =
     {
-      aarch64-linux = "sha256-hWWtCvSx0dPJhuUWXAJ63TBzV5GC85jdf01yjSXp7GI=";
-      x86_64-linux = "sha256-ACxuHGntD6DqOBiHJHytrfrslIE3X6jY0rFzHuq/QLg=";
+      aarch64-linux = "sha256-ArqViCg753HJdDyubQE+RXFM2iypcL6WilqfTbJepEY=";
+      x86_64-linux = "sha256-9hZT+192RRKdMJKoLyHOPm9w0Kdf4uhhsOdBd5DywgA=";
     }
     .${system} or throwSystem;
 in
