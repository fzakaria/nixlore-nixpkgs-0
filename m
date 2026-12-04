From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sish: 4.1.1 -> 4.1.2
Date: Fri, 04 Dec 2026 03:34:14 +0000
Message-ID: <597323.patch.caea63fda86a@nixpkgs.nixlore.dev>
In-Reply-To: <597323@nixpkgs.nixlore.dev>
References: <597323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597323/commits/caea63fda86a8172334409f64459c96e65cc5ab2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sish/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sish/package.nix b/pkgs/by-name/si/sish/package.nix
index 716979dc4d59..4e42e7a606be 100644
--- a/pkgs/by-name/si/sish/package.nix
+++ b/pkgs/by-name/si/sish/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "sish";
-  version = "4.1.1";
+  version = "4.1.2";
 
   src = fetchFromGitHub {
     owner = "antoniomika";
     repo = "sish";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wT3mjV5k4cQjXq2UWVdxZpqAvs42RgsRxN4rn+pH01E=";
+    hash = "sha256-zAa7p8ki3LrtSDD5Dl2qFRa3XbSfCjXzlmcPCt12YXE=";
   };
 
-  vendorHash = "sha256-iEm9nYsXVLkEJWtGBQ5B909T/X1h2+0ySuS82m/of38=";
+  vendorHash = "sha256-FybINhw8wM5PIy8iJW9ESKJhqVRIVWkyFp8397Sk3ow=";
 
   ldflags = [
     "-s"
