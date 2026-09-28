From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/33] nomachine-client: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:11 +0000
Message-ID: <568021.patch.b35444262a65@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/b35444262a6555168b872f18bc03cf2dd7da804e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomachine-client/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nomachine-client/package.nix b/pkgs/by-name/no/nomachine-client/package.nix
index 0f9a0f6653e9..bf093a2414b0 100644
--- a/pkgs/by-name/no/nomachine-client/package.nix
+++ b/pkgs/by-name/no/nomachine-client/package.nix
@@ -98,7 +98,8 @@ stdenv.mkDerivation rec {
     homepage = "https://www.nomachine.com/";
     mainProgram = "nxplayer";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = {
+    license = lib.licenses.mkLicense {
+      shortName = "noMachine";
       fullName = "NoMachine End User License Agreement, version 9";
       url = "https://www.nomachine.com/licensing/nomachine-end-user-license-agreement";
       free = false;
