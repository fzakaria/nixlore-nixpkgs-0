From: "MCSeekeri" <mcseekeri@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sniffnet: use system aws-lc
Date: Mon, 09 Nov 2026 08:06:28 +0000
Message-ID: <585310.patch.ef962988a6c8@nixpkgs.nixlore.dev>
In-Reply-To: <585310@nixpkgs.nixlore.dev>
References: <585310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585310/commits/ef962988a6c811b491177daeb5c05e7518d34f1f
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sniffnet/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sn/sniffnet/package.nix b/pkgs/by-name/sn/sniffnet/package.nix
index 5ad8a0a6459a..c9f4a7975839 100644
--- a/pkgs/by-name/sn/sniffnet/package.nix
+++ b/pkgs/by-name/sn/sniffnet/package.nix
@@ -10,6 +10,7 @@
   # buildInputs
   libpcap,
   openssl,
+  aws-lc,
   alsa-lib,
   expat,
   fontconfig,
@@ -45,6 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     libpcap
     openssl
+    aws-lc
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
