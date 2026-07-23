From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] focuswriter: 1.9.0 -> 1.9.1
Date: Thu, 23 Jul 2026 20:37:31 +0000
Message-ID: <545019.patch.f24e4c947421@nixpkgs.nixlore.dev>
In-Reply-To: <545019@nixpkgs.nixlore.dev>
References: <545019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545019/commits/f24e4c9474213589b256e7285046c8f72acde657
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/focuswriter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/focuswriter/package.nix b/pkgs/by-name/fo/focuswriter/package.nix
index 9f04ec316f69..c9cae8fc2af3 100644
--- a/pkgs/by-name/fo/focuswriter/package.nix
+++ b/pkgs/by-name/fo/focuswriter/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "focuswriter";
-  version = "1.9.0";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "gottcode";
     repo = "focuswriter";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wGm+0bB4dxH6PA6993pDZopSMDNVoIHPcQXkdllcjHU=";
+    hash = "sha256-Rr2v9WpyeE57uikPGvbS58Zzhb1NAIAUMblF8LWIcVo=";
   };
 
   nativeBuildInputs = [
