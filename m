From: "Tony Wasserka" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] processing: set meta.mainProgram
Date: Sun, 30 Nov 2025 16:22:31 +0000
Message-ID: <466611.patch.e47214806c0c@nixpkgs.nixlore.dev>
In-Reply-To: <466611@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611/commits/e47214806c0cce1fbfa116b35dfd9e0054d3cbe7
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/processing/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix
index e3cf770520a3..01d8be918e92 100644
--- a/pkgs/by-name/pr/processing/package.nix
+++ b/pkgs/by-name/pr/processing/package.nix
@@ -177,6 +177,7 @@ stdenv.mkDerivation rec {
       gpl2Only
       lgpl21Only
     ];
+    mainProgram = "Processing";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ evan-goode ];
     sourceProvenance = with lib.sourceTypes; [
