From: "Samuel Hopstock" <masrepus97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make spectre-cli work with CMake 4
Date: Tue, 07 Oct 2025 20:10:23 +0000
Message-ID: <449631.patch.4c3e67f112be@nixpkgs.nixlore.dev>
In-Reply-To: <449631@nixpkgs.nixlore.dev>
References: <449631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449631/commits/4c3e67f112be7a2264576fb3dad45c6d44f811ff
X-GitHub-Login: Masrepus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spectre-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/spectre-cli/package.nix b/pkgs/by-name/sp/spectre-cli/package.nix
index bafb0a70f6ca..9999de9b1111 100644
--- a/pkgs/by-name/sp/spectre-cli/package.nix
+++ b/pkgs/by-name/sp/spectre-cli/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
     "-DBUILD_SPECTRE_TESTS=ON"
   ];
 
