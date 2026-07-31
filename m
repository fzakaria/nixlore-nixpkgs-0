From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] g3proxy: 1.12.3 -> 1.12.4
Date: Fri, 31 Jul 2026 16:28:15 +0000
Message-ID: <547818.patch.7d80c9fbcc2b@nixpkgs.nixlore.dev>
In-Reply-To: <547818@nixpkgs.nixlore.dev>
References: <547818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547818/commits/7d80c9fbcc2b78d66b3ae174f27f89ca89fdf6c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/g3/g3proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/g3/g3proxy/package.nix b/pkgs/by-name/g3/g3proxy/package.nix
index 659e80b0802a..b86c1b6100a8 100644
--- a/pkgs/by-name/g3/g3proxy/package.nix
+++ b/pkgs/by-name/g3/g3proxy/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "g3proxy";
-  version = "1.12.3";
+  version = "1.12.4";
 
   src = fetchFromGitHub {
     owner = "bytedance";
     repo = "g3";
     tag = "g3proxy-v${finalAttrs.version}";
-    hash = "sha256-oVjHJPLNWV2bSJcm7La1z0M93kooYBZ+lSayYQ4aUxg=";
+    hash = "sha256-EbvsDFdXC0tRpl+wdZLKO97MW9paNOXgBFZqiOSFfLQ=";
   };
 
-  cargoHash = "sha256-zHnvrSI3NLyL7eP5PjB0xvLC7SjG/4UifR3OlqwwVIg=";
+  cargoHash = "sha256-A7BI6NFzYy5rndotqSbGZbiPgX5TJa69JagnWg9tTAE=";
 
   cargoBuildFlags = [
     "-p"
