From: "sparks" <sparky3387@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haruna: add kdePackages.kdeclarative to buildInputs
Date: Sun, 17 Aug 2025 09:09:52 +0000
Message-ID: <434420.patch.b1ff0e555ee2@nixpkgs.nixlore.dev>
In-Reply-To: <434420@nixpkgs.nixlore.dev>
References: <434420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434420/commits/b1ff0e555ee2151ac242829bfc0b62e50ba5d055
X-GitHub-Login: sparky3387
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haruna/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ha/haruna/package.nix b/pkgs/by-name/ha/haruna/package.nix
index 220d54c80a8c..467a6427dbeb 100644
--- a/pkgs/by-name/ha/haruna/package.nix
+++ b/pkgs/by-name/ha/haruna/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
     ffmpeg-headless
     kdePackages.kconfig
     kdePackages.kcoreaddons
+    kdePackages.kdeclarative
     kdePackages.kfilemetadata
     kdePackages.ki18n
     kdePackages.kiconthemes
