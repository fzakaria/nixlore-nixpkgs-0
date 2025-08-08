From: "yorenapu" <yorenapu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postman: 11.56.4 -> 11.57.6
Date: Fri, 08 Aug 2025 23:56:28 +0000
Message-ID: <432129.patch.14d3dd04cd4c@nixpkgs.nixlore.dev>
In-Reply-To: <432129@nixpkgs.nixlore.dev>
References: <432129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432129/commits/14d3dd04cd4c80af45c11028d1a83f1ef9cdcb92
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postman/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/postman/package.nix b/pkgs/by-name/po/postman/package.nix
index af3aa3a9e8e5..8781b86b1c80 100644
--- a/pkgs/by-name/po/postman/package.nix
+++ b/pkgs/by-name/po/postman/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "postman";
-  version = "11.56.4";
+  version = "11.57.6";
 
   src =
     let
@@ -27,10 +27,10 @@ let
       name = "postman-${version}.${if stdenvNoCC.hostPlatform.isLinux then "tar.gz" else "zip"}";
       url = "https://dl.pstmn.io/download/version/${version}/${system}";
       hash = selectSystem {
-        aarch64-darwin = "sha256-DNhTzTul3SZSsqc3g1oOSSl1sGQ3t6FD5bbL4dMHzEk=";
-        aarch64-linux = "sha256-8CaqyMuZEcdgKfE2OxHCEAVsTFBtFDOfdHfTWASJAU4=";
-        x86_64-darwin = "sha256-cRHyqNBW/1l2VsK89ue2K+X/Uszpzu9wXg4O91Adfy4=";
-        x86_64-linux = "sha256-bwvNmcSBbwLt3kNbd05Yy2IgNHUJx7qTvDMKrGmOOi0=";
+        aarch64-darwin = "sha256-TUyjSPDUeTYooR7BlIeSgOxwiXGL7ILuGjds30etWw8=";
+        aarch64-linux = "sha256-JNqKKb1NhIHSGbbHwSNatB/op/rZQKDIGx2+iguAHK0=";
+        x86_64-darwin = "sha256-R4hls4t5FxQZgP8tRF5CC3jV6wdT6Z/Inv62JIbg7ew=";
+        x86_64-linux = "sha256-r8JEio2YSVLAhg4tqBSAsQjGR+FWhU04ka+YeaBeEJc=";
       };
     };
 
