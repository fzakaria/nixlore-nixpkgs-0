From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] mfcl3770cdwdriver: set pname
Date: Mon, 02 Feb 2026 11:34:33 +0000
Message-ID: <486244.patch.53f65fc5f1b9@nixpkgs.nixlore.dev>
In-Reply-To: <486244@nixpkgs.nixlore.dev>
References: <486244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486244/commits/53f65fc5f1b9718d3e052453c2c7e5f14937dfbb
X-GitHub-Login: shaogme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix b/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
index b165938d487f..812259156556 100644
--- a/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
+++ b/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
@@ -24,9 +24,9 @@ let
 
 in
 rec {
-  driver = pkgsi686Linux.stdenv.mkDerivation rec {
+  driver = pkgsi686Linux.stdenv.mkDerivation {
     inherit src version;
-    name = "${model}drv-${version}";
+    pname = "${model}drv";
 
     nativeBuildInputs = [
       dpkg
