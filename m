From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomato-c: 1.2.2 -> 1.3.2
Date: Thu, 19 Nov 2026 19:24:31 +0000
Message-ID: <590564.patch.d31657a6245a@nixpkgs.nixlore.dev>
In-Reply-To: <590564@nixpkgs.nixlore.dev>
References: <590564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590564/commits/d31657a6245a2ba83d38e8e34fc007cd556473ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomato-c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tomato-c/package.nix b/pkgs/by-name/to/tomato-c/package.nix
index e31b79be85bb..1c26adce74df 100644
--- a/pkgs/by-name/to/tomato-c/package.nix
+++ b/pkgs/by-name/to/tomato-c/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tomato-c";
-  version = "1.2.2";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "gabrielzschmitz";
     repo = "Tomato.C";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-by6ed/lZ2XABCMxjWN/iTKIg3cUX5+B/3s2oe3tzo8I=";
+    hash = "sha256-ziPmuwz0cpwrWfD5wESqdrcsU2N7RuwIPXZlarrsFmc=";
   };
 
   nativeBuildInputs = [
