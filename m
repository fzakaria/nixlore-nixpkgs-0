From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomato-c: 1.3.2 -> 1.4.0
Date: Mon, 30 Nov 2026 17:52:44 +0000
Message-ID: <595687.patch.773143b67e99@nixpkgs.nixlore.dev>
In-Reply-To: <595687@nixpkgs.nixlore.dev>
References: <595687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595687/commits/773143b67e997afad82666e78fa70ecb073d13ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomato-c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tomato-c/package.nix b/pkgs/by-name/to/tomato-c/package.nix
index 1c26adce74df..da2b9a0bff7d 100644
--- a/pkgs/by-name/to/tomato-c/package.nix
+++ b/pkgs/by-name/to/tomato-c/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tomato-c";
-  version = "1.3.2";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "gabrielzschmitz";
     repo = "Tomato.C";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ziPmuwz0cpwrWfD5wESqdrcsU2N7RuwIPXZlarrsFmc=";
+    hash = "sha256-wm+/thXKTRSrpAf65PJvrRjwr0cUeZcZuL2ZefCpnhU=";
   };
 
   nativeBuildInputs = [
