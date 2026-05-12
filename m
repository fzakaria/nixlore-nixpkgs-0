From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projectm_3: set meta.mainProgram
Date: Tue, 12 May 2026 23:58:36 +0000
Message-ID: <519586.patch.79ae2e529829@nixpkgs.nixlore.dev>
In-Reply-To: <519586@nixpkgs.nixlore.dev>
References: <519586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519586/commits/79ae2e5298293b0e2a52dbaa9c060fdb469bf115
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projectm_3/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/projectm_3/package.nix b/pkgs/by-name/pr/projectm_3/package.nix
index fb283966c723..e963de012442 100644
--- a/pkgs/by-name/pr/projectm_3/package.nix
+++ b/pkgs/by-name/pr/projectm_3/package.nix
@@ -64,5 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
       The open-source project that reimplements the esteemed Winamp Milkdrop by Geiss in a more modern, cross-platform reusable library.
       Read an audio input and produces mesmerizing visuals, detecting tempo, and rendering advanced equations into a limitless array of user-contributed visualizations.
     '';
+    mainProgram = "projectMSDL";
   };
 })
