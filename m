From: "v0idn1x" <anhduongfa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxwm: 0.12.0 -> 0.13.0
Date: Fri, 04 Dec 2026 03:08:04 +0000
Message-ID: <597314.patch.f39a35d6a02b@nixpkgs.nixlore.dev>
In-Reply-To: <597314@nixpkgs.nixlore.dev>
References: <597314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597314/commits/f39a35d6a02b6a75affcfb9caf3cba13c9b77edb
X-GitHub-Login: AiEmStylix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxwm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ox/oxwm/package.nix b/pkgs/by-name/ox/oxwm/package.nix
index aa3d944000aa..d1e5a66e6175 100644
--- a/pkgs/by-name/ox/oxwm/package.nix
+++ b/pkgs/by-name/ox/oxwm/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "oxwm";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "tonybanters";
     repo = "oxwm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N0uKA51AR0YFUcp6MdIiJS5HtHobSaDdXPRrMEOCSEM=";
+    hash = "sha256-PnEF4Qus7h0Wyr9U8mhQ83uWxfz6VUZ99I1YJgjUK6w=";
   };
 
   deps = callPackage ./build.zig.zon.nix { };
