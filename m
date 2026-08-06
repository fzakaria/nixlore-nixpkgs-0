From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vicinae: drop whispersofthedawn as maintainer
Date: Thu, 06 Aug 2026 02:15:45 +0000
Message-ID: <549725.patch.2ad2fddbf39f@nixpkgs.nixlore.dev>
In-Reply-To: <549725@nixpkgs.nixlore.dev>
References: <549725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549725/commits/2ad2fddbf39fb1b75755627f84490eb8a7ed0808
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vicinae/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 90dcfe198c37..07305a7859d3 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -113,10 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Native, fast, extensible launcher for the desktop";
     homepage = "https://github.com/vicinaehq/vicinae";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      whispersofthedawn
-      zstg
-    ];
+    maintainers = with lib.maintainers; [ zstg ];
     platforms = lib.platforms.linux;
     mainProgram = "vicinae";
   };
