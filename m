From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mfcl3770cdwcupswrapper: set pname
Date: Sun, 01 Feb 2026 11:38:34 +0000
Message-ID: <485905.patch.b66adc2d6c35@nixpkgs.nixlore.dev>
In-Reply-To: <485905@nixpkgs.nixlore.dev>
References: <485905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485905/commits/b66adc2d6c356537b0717f7480ba6b932f878f9c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix b/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
index 812259156556..a9f1900b1bc2 100644
--- a/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
+++ b/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
@@ -69,9 +69,9 @@ rec {
     };
   };
 
-  cupswrapper = stdenv.mkDerivation rec {
+  cupswrapper = stdenv.mkDerivation {
     inherit version src;
-    name = "${model}cupswrapper-${version}";
+    pname = "${model}cupswrapper";
 
     nativeBuildInputs = [
       dpkg
