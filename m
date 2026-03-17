From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: 9.0.7 -> 9.0.8
Date: Tue, 17 Mar 2026 07:53:31 +0000
Message-ID: <500660.patch.fd46e307d4c4@nixpkgs.nixlore.dev>
In-Reply-To: <500660@nixpkgs.nixlore.dev>
References: <500660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500660/commits/fd46e307d4c49af6b41f7199f05093b6d481d711
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index eba6d440f0a1..b9656b455133 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -3,23 +3,23 @@
 {
   "kicad" = {
     kicadVersion = {
-      version = "9.0.7";
+      version = "9.0.8";
       src = {
-        rev = "45f01a94961af4dfa9a179d25bcf642cd8c80b92";
-        sha256 = "0glsdq5c54d2sif0jmpym79i6vham5w3kzcvcr0yq5nimqig7h0q";
+        rev = "1b361e77008b6a38253c4d90d7c749f4aef0f07f";
+        sha256 = "1b995p0qb9cjpj0n3x3szbqr6d7fxwmrp2nbx37y7ym2bc1lpxd8";
       };
     };
     libVersion = {
-      version = "9.0.7";
+      version = "9.0.8";
       libSources = {
-        symbols.rev = "65d897cc92950ff2af888eb67e527ba7a2b99fe8";
+        symbols.rev = "83b87ce54ef7c17da4cefe45ad99a5f8d375abe6";
         symbols.sha256 = "08qb4rqxsyhrcvj1k200m2c06jjy7jwjmf9n1qkcm0biqqc5dba4";
-        templates.rev = "cdf507d0373b5bfd8161b45f6fb86a49b56c4694";
+        templates.rev = "319c71222af4205673e0cab9d772a02bbb34c597";
         templates.sha256 = "0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
-        footprints.rev = "084757e0326f98c10943b8ffe5be284fe912a160";
+        footprints.rev = "384ecd066fcaef6aacdd099ca0bb7c47499a9a4b";
         footprints.sha256 = "1w7dkb93s84ymi1syxpzacbmkxlnlh0k4z1c62nabspb901nn524";
-        packages3d.rev = "123ddef066ce40e20443e678c5baf6a7d4a04399";
-        packages3d.sha256 = "1bv1k8i01x7gyayrlkzl3d2nsf7mcdmzx8gjwx1i2va9557rgli9";
+        packages3d.rev = "6b3a47da075011b33b6de17aa499690f8c5be4a7";
+        packages3d.sha256 = "1j26dmgz7xfixlqrzclb1wpc6zkd10n1fq7rmdrgwwx083p3c7a8";
       };
     };
   };
