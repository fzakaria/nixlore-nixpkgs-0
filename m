From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatbuffers: 25.12.19 -> 25.12.19-2026-02-06-03fffb2
Date: Wed, 25 Feb 2026 03:29:09 +0000
Message-ID: <493897.patch.09172a3cd63d@nixpkgs.nixlore.dev>
In-Reply-To: <493897@nixpkgs.nixlore.dev>
References: <493897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493897/commits/09172a3cd63d37cf0a70938c92eea63ac9366a43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatbuffers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flatbuffers/package.nix b/pkgs/by-name/fl/flatbuffers/package.nix
index 4ab64ae642ab..717e4980acce 100644
--- a/pkgs/by-name/fl/flatbuffers/package.nix
+++ b/pkgs/by-name/fl/flatbuffers/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "flatbuffers";
-  version = "25.12.19";
+  version = "25.12.19-2026-02-06-03fffb2";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "flatbuffers";
     tag = "v${version}";
-    hash = "sha256-I4PthsQOOV8tsi5uRYudyqBPcbE+ZH8Q9j0Ms4HP9Ec=";
+    hash = "sha256-Q7yy5FwBwmPde8PHLHQkBoPqnVNPrasbomjoyPcPzkc=";
   };
 
   nativeBuildInputs = [
