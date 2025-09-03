From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _6tunnel: 0.13 -> 0.14
Date: Wed, 03 Sep 2025 21:28:25 +0000
Message-ID: <439983.patch.3fde3dcd620f@nixpkgs.nixlore.dev>
In-Reply-To: <439983@nixpkgs.nixlore.dev>
References: <439983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439983/commits/3fde3dcd620f287122cbfd827309cf637a74ba25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_6/_6tunnel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_6/_6tunnel/package.nix b/pkgs/by-name/_6/_6tunnel/package.nix
index d852dcb47a94..ac9b5d2f3881 100644
--- a/pkgs/by-name/_6/_6tunnel/package.nix
+++ b/pkgs/by-name/_6/_6tunnel/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "6tunnel";
-  version = "0.13";
+  version = "0.14";
 
   src = fetchFromGitHub {
     owner = "wojtekka";
     repo = "6tunnel";
     rev = version;
-    sha256 = "0zsx9d6xz5w8zvrqsm8r625gpbqqhjzvjdzc3z8yix668yg8ff8h";
+    sha256 = "sha256-ftTAFjHlXRrXH6co8bX0RY092lAmv15svZn4BKGVuq0=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
