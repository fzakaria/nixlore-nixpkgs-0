From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lighthouse-steamvr: 2.1.0 -> 2.2.0
Date: Tue, 08 Dec 2026 04:35:41 +0000
Message-ID: <599063.patch.e0c59e29301b@nixpkgs.nixlore.dev>
In-Reply-To: <599063@nixpkgs.nixlore.dev>
References: <599063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599063/commits/e0c59e29301b830acd1ce858bbca024b2aa2d9ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lighthouse-steamvr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lighthouse-steamvr/package.nix b/pkgs/by-name/li/lighthouse-steamvr/package.nix
index 6f95f9df79d0..da78c9ed007e 100644
--- a/pkgs/by-name/li/lighthouse-steamvr/package.nix
+++ b/pkgs/by-name/li/lighthouse-steamvr/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "Lighthouse";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "ShayBox";
     repo = "Lighthouse";
     rev = finalAttrs.version;
-    hash = "sha256-TCl3X1AmJx53Dr0A9DYbk0HkaDjW0dgD4Jssg7W4vFk=";
+    hash = "sha256-WlzGIBW0ptay4MnFPfwhdnggSGitkByCDWkz8s2l4Js=";
   };
 
-  cargoHash = "sha256-1xl8X0JQbeGlM5wMdTpFQsZ2lLPndOZSU57zVc6rhe8=";
+  cargoHash = "sha256-vHjfNJzQetr+yKBQlEzxyQea60P+lfVBx/O9FX0/gB8=";
 
   nativeBuildInputs = [ pkg-config ];
 
