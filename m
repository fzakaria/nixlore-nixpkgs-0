From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goaccess: 1.11 -> 1.12
Date: Sat, 19 Sep 2026 04:58:57 +0000
Message-ID: <564786.patch.8f5c8b073468@nixpkgs.nixlore.dev>
In-Reply-To: <564786@nixpkgs.nixlore.dev>
References: <564786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564786/commits/8f5c8b073468c8f8e4be4abd67e0ad26f927246e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goaccess/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goaccess/package.nix b/pkgs/by-name/go/goaccess/package.nix
index dc2ee4b52ccd..31b9c50920a3 100644
--- a/pkgs/by-name/go/goaccess/package.nix
+++ b/pkgs/by-name/go/goaccess/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "goaccess";
-  version = "1.11";
+  version = "1.12";
 
   src = fetchFromGitHub {
     owner = "allinurl";
     repo = "goaccess";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Z57T0MPs3ytwi32fMF67j8h7ml20cw4Hf+/DEg5AQY=";
+    hash = "sha256-hLabLVnLCCIAuQbzUxiPomLzFXGk65Ea+COdDqPW0pM=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
