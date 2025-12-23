From: "Claude Opus 5.5" <noreply@anthropic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] crosstool-ng: 1.28.0 -> 1.29.0
Date: Tue, 23 Dec 2025 02:56:25 +0000
Message-ID: <473480.patch.0a8f90efb2a3@nixpkgs.nixlore.dev>
In-Reply-To: <473480@nixpkgs.nixlore.dev>
References: <473480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473480/commits/0a8f90efb2a33ac62574c5ce006b22964954dd33
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crosstool-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crosstool-ng/package.nix b/pkgs/by-name/cr/crosstool-ng/package.nix
index d67126b38811..90f500cd7de2 100644
--- a/pkgs/by-name/cr/crosstool-ng/package.nix
+++ b/pkgs/by-name/cr/crosstool-ng/package.nix
@@ -20,11 +20,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "crosstool-ng";
-  version = "1.28.0";
+  version = "1.29.0";
 
   src = fetchurl {
     url = "https://github.com/crosstool-ng/crosstool-ng/releases/download/crosstool-ng-${finalAttrs.version}/crosstool-ng-${finalAttrs.version}.tar.xz";
-    hash = "sha256-V1DimivaXNjWeQBZJXaxZwoZh6Tc1eT2vq4JE4ofVpk=";
+    hash = "sha256-Hgxe/PKvZ0mTt0oXg/54cnyNNLUA66sH6xuwpFyPzIc=";
   };
 
   nativeBuildInputs = [
