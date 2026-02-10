From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] focuswriter: 1.8.13 -> 1.9.0
Date: Tue, 10 Feb 2026 20:17:23 +0000
Message-ID: <489195.patch.1ad147641204@nixpkgs.nixlore.dev>
In-Reply-To: <489195@nixpkgs.nixlore.dev>
References: <489195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489195/commits/1ad147641204e6ea8ef602c1a8e458981b4d0070
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/focuswriter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/focuswriter/package.nix b/pkgs/by-name/fo/focuswriter/package.nix
index e1eab242465b..9f04ec316f69 100644
--- a/pkgs/by-name/fo/focuswriter/package.nix
+++ b/pkgs/by-name/fo/focuswriter/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "focuswriter";
-  version = "1.8.13";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "gottcode";
     repo = "focuswriter";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lKhgfFPEcipQcW1S2+ntglVacH6dEcGpnNHvwgeVIzI=";
+    hash = "sha256-wGm+0bB4dxH6PA6993pDZopSMDNVoIHPcQXkdllcjHU=";
   };
 
   nativeBuildInputs = [
