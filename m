From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] qlcplus: remove leftover postInstall
Date: Sat, 17 Oct 2026 08:31:12 +0000
Message-ID: <575180.patch.80ee7134cab1@nixpkgs.nixlore.dev>
In-Reply-To: <575180@nixpkgs.nixlore.dev>
References: <575180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575180/commits/80ee7134cab16585cfe058484416bba25dce9c47
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlcplus/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ql/qlcplus/package.nix b/pkgs/by-name/ql/qlcplus/package.nix
index 6f73de9a68a2..4998ca0d8a63 100644
--- a/pkgs/by-name/ql/qlcplus/package.nix
+++ b/pkgs/by-name/ql/qlcplus/package.nix
@@ -93,10 +93,6 @@ stdenv.mkDerivation rec {
 
   doInstallCheck = true;
 
-  postInstall = ''
-    ln -sf $out/lib/*/libqlcplus* $out/lib
-  '';
-
   passthru.updateScript = nix-update-script {
     # Tags look like QLC+_5.3.0
     extraArgs = [ "--version-regex=^QLC\\+_(.*)$" ];
