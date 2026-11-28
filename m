From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socket_wrapper: 1.5.2 -> 1.5.3
Date: Sat, 28 Nov 2026 01:01:59 +0000
Message-ID: <594411.patch.288e0f614696@nixpkgs.nixlore.dev>
In-Reply-To: <594411@nixpkgs.nixlore.dev>
References: <594411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594411/commits/288e0f614696a259c96c580000a064d54afdf9d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socket_wrapper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/socket_wrapper/package.nix b/pkgs/by-name/so/socket_wrapper/package.nix
index f6c92f047df9..37ec2380799f 100644
--- a/pkgs/by-name/so/socket_wrapper/package.nix
+++ b/pkgs/by-name/so/socket_wrapper/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "socket_wrapper";
-  version = "1.5.2";
+  version = "1.5.3";
 
   src = fetchurl {
     url = "mirror://samba/cwrap/socket_wrapper-${finalAttrs.version}.tar.gz";
-    hash = "sha256-iw9NbCrn9fD0dfA/rVSWytuMtXkUqBFhZZkJLNgwtW4=";
+    hash = "sha256-wo4JG4gE+jZox0CO+BEgZW5FgJ0o3h2m9Nh+COam31U=";
   };
 
   nativeBuildInputs = [
