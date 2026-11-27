From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tparse: 0.18.0 -> 0.20.0
Date: Fri, 27 Nov 2026 17:05:23 +0000
Message-ID: <594265.patch.6c31bf3a14c4@nixpkgs.nixlore.dev>
In-Reply-To: <594265@nixpkgs.nixlore.dev>
References: <594265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594265/commits/6c31bf3a14c4e4b35eca72d3b88c7a9d3d67fb51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tparse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tp/tparse/package.nix b/pkgs/by-name/tp/tparse/package.nix
index 25d613163884..ad969ba6a3a5 100644
--- a/pkgs/by-name/tp/tparse/package.nix
+++ b/pkgs/by-name/tp/tparse/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tparse";
-  version = "0.18.0";
+  version = "0.20.0";
 
   src = fetchFromGitHub {
     owner = "mfridman";
     repo = "tparse";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-oJApKmdo8uvnm6npXpzcKBRRkZ901AH1kZqGuoLdB3U=";
+    hash = "sha256-ecq5OHNXQOkTyNZ2bvP4hBuIdWT/TkUQoXxHGqf69+A=";
   };
 
-  vendorHash = "sha256-4W6RryyQByUcwM2P2jmG2wXjNMrnpcCTSOJiw1M/Kd0=";
+  vendorHash = "sha256-dV6roD9wTEiRmKAnAgbgGYrf7emwOI3AAFoEDiNnVZE=";
 
   ldflags = [
     "-s"
