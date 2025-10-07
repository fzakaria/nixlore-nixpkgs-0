From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] animatch: enable strictDeps
Date: Tue, 07 Oct 2025 02:22:12 +0000
Message-ID: <449327.patch.f3868b2591b1@nixpkgs.nixlore.dev>
In-Reply-To: <449327@nixpkgs.nixlore.dev>
References: <449327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449327/commits/f3868b2591b1dc84cdbee62a676820fb1426302b
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/animatch/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/animatch/package.nix b/pkgs/by-name/an/animatch/package.nix
index 0e21be03a747..e85ea5fe0253 100644
--- a/pkgs/by-name/an/animatch/package.nix
+++ b/pkgs/by-name/an/animatch/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation rec {
     "-DLIBSUPERDERPY_STATIC=ON" # recommended by upstream for coexistence with other superderpy games
   ];
 
+  strictDeps = true;
+
   meta = {
     homepage = "https://gitlab.com/HolyPangolin/animatch/";
     description = "Cute match three game for the Librem 5 smartphone";
