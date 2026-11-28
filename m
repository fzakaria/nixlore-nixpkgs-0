From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gefyra: 2.5.7 -> 2.5.10
Date: Sat, 28 Nov 2026 22:08:28 +0000
Message-ID: <594741.patch.45f215bb7812@nixpkgs.nixlore.dev>
In-Reply-To: <594741@nixpkgs.nixlore.dev>
References: <594741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594741/commits/45f215bb7812a53a196384c338d8f0d35ce1e16b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gefyra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gefyra/package.nix b/pkgs/by-name/ge/gefyra/package.nix
index b17ef337d15e..6dc9af6eea38 100644
--- a/pkgs/by-name/ge/gefyra/package.nix
+++ b/pkgs/by-name/ge/gefyra/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gefyra";
-  version = "2.5.7";
+  version = "2.5.10";
 
   src = fetchzip {
     url = "https://github.com/gefyrahq/gefyra/releases/download/${finalAttrs.version}/gefyra-${finalAttrs.version}-linux-amd64.zip";
-    hash = "sha256-viyeu1pAOkKdwMJ7gwfycW/EXbmFXlnV0QYban0Y1/A=";
+    hash = "sha256-Q2/JNjiolyb2CLgRd5jYjvbYEurEQ5uQcxxhoRfcFwM=";
     stripRoot = false;
   };
 
