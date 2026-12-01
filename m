From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-shell: 2.2.0 -> 2.3.0
Date: Tue, 01 Dec 2026 03:21:46 +0000
Message-ID: <595924.patch.18a91ddd0ecc@nixpkgs.nixlore.dev>
In-Reply-To: <595924@nixpkgs.nixlore.dev>
References: <595924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595924/commits/18a91ddd0eccc83fd74456a85a6692664f1f4845
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-shell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-shell/package.nix b/pkgs/by-name/ni/nixos-shell/package.nix
index 237195bb2014..ef1f0c22057c 100644
--- a/pkgs/by-name/ni/nixos-shell/package.nix
+++ b/pkgs/by-name/ni/nixos-shell/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nixos-shell";
-  version = "2.2.0";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "nixos-shell";
     rev = finalAttrs.version;
-    sha256 = "sha256-sVlbbhRVpAJ8fcjdwJFXlw9MOpb9aqFmAzDCzDi0jqo=";
+    sha256 = "sha256-oeUc3lTr0PtqHYX0Kwt5GwA3ZToIlDniR0LLSKGh2KQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
