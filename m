From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sg3_utils: split man, dev & lib outputs
Date: Mon, 09 Feb 2026 13:16:48 +0000
Message-ID: <488724.patch.d4c0f9ec4d70@nixpkgs.nixlore.dev>
In-Reply-To: <488724@nixpkgs.nixlore.dev>
References: <488724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488724/commits/d4c0f9ec4d70539ec941800fc20ad3625154e5f8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sg3_utils/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sg/sg3_utils/package.nix b/pkgs/by-name/sg/sg3_utils/package.nix
index 8a95acc86b75..394342eaf4fc 100644
--- a/pkgs/by-name/sg/sg3_utils/package.nix
+++ b/pkgs/by-name/sg/sg3_utils/package.nix
@@ -18,6 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '/usr/bin/sg_' "$out/bin/sg_"
   '';
 
+  outputs = [
+    "out"
+    "man"
+    "dev"
+    "lib"
+  ];
+
   meta = {
     homepage = "https://sg.danny.cz/sg/";
     changelog = "https://sg.danny.cz/sg/p/sg3_utils.ChangeLog";
