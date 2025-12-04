From: "Dmitry Shachnev" <mitya57@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libpostal: 1.1 -> 1.1.4
Date: Thu, 04 Dec 2025 16:43:32 +0000
Message-ID: <467868.patch.9e948937da84@nixpkgs.nixlore.dev>
In-Reply-To: <467868@nixpkgs.nixlore.dev>
References: <467868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467868/commits/9e948937da849b2d5b4c112d58f518c37f9add61
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpostal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpostal/package.nix b/pkgs/by-name/li/libpostal/package.nix
index 4cdafbe4680d..5b89c8564d7d 100644
--- a/pkgs/by-name/li/libpostal/package.nix
+++ b/pkgs/by-name/li/libpostal/package.nix
@@ -27,13 +27,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libpostal";
-  version = "1.1";
+  version = "1.1.4";
 
   src = fetchFromGitHub {
     owner = "openvenues";
     repo = "libpostal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7G/CjYdVzsrvUFXGODoXgXoRp8txkl5SddcPtgltrjY=";
+    hash = "sha256-L7t/z5mBrV7RxRrkYDRyKhjQRS1p5EOE01f2eEOUxfI=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
