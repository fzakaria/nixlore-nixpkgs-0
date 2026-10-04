From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] phpExtensions.uv: 0.3.0 -> 0.3.1
Date: Sun, 04 Oct 2026 21:36:32 +0000
Message-ID: <570295.patch.8fabbaf5c62d@nixpkgs.nixlore.dev>
In-Reply-To: <570295@nixpkgs.nixlore.dev>
References: <570295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570295/commits/8fabbaf5c62de79d04560472433b92f028cd5cef
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/uv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/uv/default.nix b/pkgs/development/php-packages/uv/default.nix
index f90e100089ca..c9ef4f37d9d8 100644
--- a/pkgs/development/php-packages/uv/default.nix
+++ b/pkgs/development/php-packages/uv/default.nix
@@ -7,13 +7,13 @@
 
 buildPecl rec {
   pname = "uv";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "amphp";
     repo = "ext-uv";
     rev = "v${version}";
-    hash = "sha256-RYb7rszHbdTLfBi66o9hVkFwX+7RlcxH5PAw5frjpFg=";
+    hash = "sha256-CM81dStUgQpLIb7s6jlWkP3v4WyyxjZ+3EX80tdSPc0=";
   };
 
   buildInputs = [ libuv ];
