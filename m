From: "Rasheeq Azad" <rasheeqhere@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ntfs3g: set meta.mainProgram
Date: Thu, 14 Aug 2025 00:53:20 +0000
Message-ID: <433527.patch.713db4401713@nixpkgs.nixlore.dev>
In-Reply-To: <433527@nixpkgs.nixlore.dev>
References: <433527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433527/commits/713db440171375aef4a79af8e63c9d0e283d61f2
X-GitHub-Login: howtonotwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntfs3g/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nt/ntfs3g/package.nix b/pkgs/by-name/nt/ntfs3g/package.nix
index 43b91dfc0f82..b6a177a92035 100644
--- a/pkgs/by-name/nt/ntfs3g/package.nix
+++ b/pkgs/by-name/nt/ntfs3g/package.nix
@@ -84,6 +84,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/tuxera/ntfs-3g";
     description = "FUSE-based NTFS driver with full write support";
     maintainers = with maintainers; [ dezgeg ];
+    mainProgram = "ntfs-3g";
     platforms = with platforms; darwin ++ linux;
     license = with licenses; [
       gpl2Plus # ntfs-3g itself
