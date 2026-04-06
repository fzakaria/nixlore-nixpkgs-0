From: "DNKYr" <dnkyr2007@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ani-cli: 4.10 -> 4.11
Date: Mon, 06 Apr 2026 15:41:51 +0000
Message-ID: <507300.patch.6ded24dcf319@nixpkgs.nixlore.dev>
In-Reply-To: <507300@nixpkgs.nixlore.dev>
References: <507300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507300/commits/6ded24dcf3196abda9a2762007278aeb94851a4c
X-GitHub-Login: DNKYr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ani-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ani-cli/package.nix b/pkgs/by-name/an/ani-cli/package.nix
index b399dd8a704d..58dcf2ddb4ec 100644
--- a/pkgs/by-name/an/ani-cli/package.nix
+++ b/pkgs/by-name/an/ani-cli/package.nix
@@ -27,13 +27,13 @@ in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ani-cli";
-  version = "4.10";
+  version = "4.11";
 
   src = fetchFromGitHub {
     owner = "pystardust";
     repo = "ani-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R/YQ02ctTcAEzrVyWlaCHi1YW82iPrMBbbMNP21r0p8=";
+    hash = "sha256-gQprGtKXXpDm66dFWsrriL4G0NPav+nqm8T6wkdbgk8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
