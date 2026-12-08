From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groovy: 6.0.0 -> 6.0.1
Date: Tue, 08 Dec 2026 08:06:00 +0000
Message-ID: <599109.patch.e3eda7c7c937@nixpkgs.nixlore.dev>
In-Reply-To: <599109@nixpkgs.nixlore.dev>
References: <599109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599109/commits/e3eda7c7c93752c02ef82daeda37c23b64a3b52d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/groovy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/groovy/package.nix b/pkgs/by-name/gr/groovy/package.nix
index c78776915a53..ca7186ec2af5 100644
--- a/pkgs/by-name/gr/groovy/package.nix
+++ b/pkgs/by-name/gr/groovy/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "groovy";
-  version = "6.0.0";
+  version = "6.0.1";
 
   src = fetchurl {
     url = "mirror://apache/groovy/${finalAttrs.version}/distribution/apache-groovy-binary-${finalAttrs.version}.zip";
-    hash = "sha256-VKsah38B2i7RbtQ8Hteo1sNrEicUxpWXEnAOiebv3nw=";
+    hash = "sha256-qgTz7e13YRccLUJg01K9cs50KytqoyhOXVMeU1Xt6IE=";
   };
 
   nativeBuildInputs = [
