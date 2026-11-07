From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clpeak: 3.1.0 -> 3.1.1
Date: Sat, 07 Nov 2026 18:37:36 +0000
Message-ID: <584634.patch.43e7b3e795e9@nixpkgs.nixlore.dev>
In-Reply-To: <584634@nixpkgs.nixlore.dev>
References: <584634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584634/commits/43e7b3e795e9291d38c549e9e74d9700fb6e7b16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clpeak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clpeak/package.nix b/pkgs/by-name/cl/clpeak/package.nix
index fbd937a53319..2b0eeac3a927 100644
--- a/pkgs/by-name/cl/clpeak/package.nix
+++ b/pkgs/by-name/cl/clpeak/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clpeak";
-  version = "3.1.0";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "krrishnarraj";
     repo = "clpeak";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-+mv4a8sxtmn4j7tv62tYbIn9wwfKHcbLC/jOHgB3a0Q=";
+    hash = "sha256-u1sy54r4ajU2v8vZbFRtptkAZfnhcqbHYcQH/3YA7L8=";
   };
 
   nativeBuildInputs = [ cmake ];
