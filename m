From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] octavePackages.octproj: modernize
Date: Tue, 11 Nov 2025 20:10:02 +0000
Message-ID: <460756.patch.a6e8f4696b0d@nixpkgs.nixlore.dev>
In-Reply-To: <460756@nixpkgs.nixlore.dev>
References: <460756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460756/commits/a6e8f4696b0de5985b96f8b6d8bdf4751f0962d9
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/octproj/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/octave-modules/octproj/default.nix b/pkgs/development/octave-modules/octproj/default.nix
index cd1a36075ec0..31e5a3a58d9a 100644
--- a/pkgs/development/octave-modules/octproj/default.nix
+++ b/pkgs/development/octave-modules/octproj/default.nix
@@ -11,7 +11,7 @@ buildOctavePackage rec {
 
   src = fetchFromBitbucket {
     owner = "jgpallero";
-    repo = pname;
+    repo = "octproj";
     rev = "OctPROJ-${version}";
     sha256 = "sha256-d/Zf172Etj+GA0cnGsQaKMjOmirE7Hwyj4UECpg7QFM=";
   };
