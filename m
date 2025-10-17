From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pianobooster: fix CMake 4 build
Date: Fri, 17 Oct 2025 12:31:03 +0000
Message-ID: <452910.patch.7c97ff04478b@nixpkgs.nixlore.dev>
In-Reply-To: <452910@nixpkgs.nixlore.dev>
References: <452910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452910/commits/7c97ff04478bff3d85ba2dbe16276a8385c0108a
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pianobooster/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pi/pianobooster/package.nix b/pkgs/by-name/pi/pianobooster/package.nix
index 69336826e737..955ad3953a16 100644
--- a/pkgs/by-name/pi/pianobooster/package.nix
+++ b/pkgs/by-name/pi/pianobooster/package.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
     "-DOpenGL_GL_PREFERENCE=GLVND"
     "-DUSE_JACK=ON"
   ];
