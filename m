From: "Sakooooo" <78461130+Sakooooo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unnamed-sdvx-clone: add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to fix build failure
Date: Sun, 19 Oct 2025 19:38:43 +0000
Message-ID: <453596.patch.ff0fedef64bc@nixpkgs.nixlore.dev>
In-Reply-To: <453596@nixpkgs.nixlore.dev>
References: <453596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453596/commits/ff0fedef64bce793e100a39dee45420476388d86
X-GitHub-Login: Sakooooo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unnamed-sdvx-clone/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/un/unnamed-sdvx-clone/package.nix b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
index 363aec592a94..a521648d06ae 100644
--- a/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
+++ b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DUSE_SYSTEM_CPR=ON"
     "-DCMAKE_BUILD_TYPE=Release"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ];
 
   # Wrapper script because the things are hardcoded so we just
