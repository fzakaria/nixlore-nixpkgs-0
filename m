From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brutespray: 2.7.3 -> 2.7.7
Date: Tue, 24 Nov 2026 10:54:58 +0000
Message-ID: <592518.patch.2967f5d9aea1@nixpkgs.nixlore.dev>
In-Reply-To: <592518@nixpkgs.nixlore.dev>
References: <592518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592518/commits/2967f5d9aea1a23899a0362ce5cf56b1cd3ad596
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brutespray/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/brutespray/package.nix b/pkgs/by-name/br/brutespray/package.nix
index 4b09140dbe06..a5bb91c56b69 100644
--- a/pkgs/by-name/br/brutespray/package.nix
+++ b/pkgs/by-name/br/brutespray/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "brutespray";
-  version = "2.7.3";
+  version = "2.7.7";
 
   src = fetchFromGitHub {
     owner = "x90skysn3k";
     repo = "brutespray";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZR/PxOp7lFby804E13k35W1WwDkb7zkGpeK61gOR+34=";
+    hash = "sha256-mNysUn45YtOG30lmWrFqvagNiY/88EEowwaeajRdoLc=";
   };
 
-  vendorHash = "sha256-nwece9Xd1qyzFx49d6OTp6H2ls/+eWVXBKcXnh8PI1o=";
+  vendorHash = "sha256-+4BR+I3uUZ2lg496im6x7aWLSg67NWL9TCPm2R/iLJk=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
