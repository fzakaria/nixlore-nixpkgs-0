From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thc-hydra: 9.7 -> 9.9
Date: Fri, 27 Nov 2026 14:46:21 +0000
Message-ID: <594208.patch.a87cca8f9733@nixpkgs.nixlore.dev>
In-Reply-To: <594208@nixpkgs.nixlore.dev>
References: <594208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594208/commits/a87cca8f9733cbc79212afac9e25e269892fc223
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thc-hydra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thc-hydra/package.nix b/pkgs/by-name/th/thc-hydra/package.nix
index 80b92eb23e03..738d4fe3b41b 100644
--- a/pkgs/by-name/th/thc-hydra/package.nix
+++ b/pkgs/by-name/th/thc-hydra/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "thc-hydra";
-  version = "9.7";
+  version = "9.9";
 
   src = fetchFromGitHub {
     owner = "vanhauser-thc";
     repo = "thc-hydra";
     rev = "v${version}";
-    sha256 = "sha256-6YNHy9k/NJkZYj0TjciPMOXMq/McGQnmj7HWk6KbgI4=";
+    sha256 = "sha256-/zmGJABZ2C0EF5oUafhdnjIXmuwf1zLwCzJBlswOS70=";
   };
 
   postPatch =
