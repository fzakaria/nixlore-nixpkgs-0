From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu-lint: 1.9.1 -> 1.9.2
Date: Thu, 12 Nov 2026 19:04:29 +0000
Message-ID: <587312.patch.0525c7089313@nixpkgs.nixlore.dev>
In-Reply-To: <587312@nixpkgs.nixlore.dev>
References: <587312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587312/commits/0525c7089313a10838eec08c54dc0d7fddfb37e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nu-lint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nu-lint/package.nix b/pkgs/by-name/nu/nu-lint/package.nix
index 6f96405f8e26..87f7912b0f73 100644
--- a/pkgs/by-name/nu/nu-lint/package.nix
+++ b/pkgs/by-name/nu/nu-lint/package.nix
@@ -12,16 +12,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu-lint";
-  version = "1.9.1";
+  version = "1.9.2";
 
   src = fetchFromCodeberg {
     owner = "wvhulle";
     repo = "nu-lint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H3zGDJ/9LyzwFkl9X+36SfKHSliIQxiajl2LHwXpEc0=";
+    hash = "sha256-2j6ib7UkvhWRmmme/ewrqyxY1ff6FAtNpoGQyoO1/zg=";
   };
 
-  cargoHash = "sha256-ILoFnyq1j6kY2YUGuuk+rVVYc6GZr+qlgebEw7RXfA0=";
+  cargoHash = "sha256-X3/aLLMXAVn7Q2EM3/I8D1tfJNq/MP1vYjoc+zSqVp0=";
 
   nativeBuildInputs = [
     pkg-config
