From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sabiql: 3.1.0 -> 3.3.0
Date: Wed, 02 Dec 2026 19:08:03 +0000
Message-ID: <596765.patch.05d784eb88ab@nixpkgs.nixlore.dev>
In-Reply-To: <596765@nixpkgs.nixlore.dev>
References: <596765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596765/commits/05d784eb88ab0f7bf7739464a6dceaac132fcb01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sabiql/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sabiql/package.nix b/pkgs/by-name/sa/sabiql/package.nix
index f0d5542d77cf..14c10b10fb4b 100644
--- a/pkgs/by-name/sa/sabiql/package.nix
+++ b/pkgs/by-name/sa/sabiql/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sabiql";
-  version = "3.1.0";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "riii111";
     repo = "sabiql";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-d4btU4LdZntmU4bXRSmnwSkH/Yf8yYKlAC6jrRsvrDI=";
+    hash = "sha256-MlZhQHR9jhZTHj40lbf7b4xitVwv/M9LTLzX/3Kpy9Q=";
   };
 
-  cargoHash = "sha256-KtYaGG/QrprxYHQEQIVGwlHBMxNMVIKLLAWBOwd+I6g=";
+  cargoHash = "sha256-D9iu8meW4Y9umEXS0Xe8kMS8tlGAOvkBnJzTeQMnxA0=";
 
   # Upstream use latest rust version need to patch use nixpkgs version
   postPatch = ''
