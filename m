From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsongrep: 0.9.0 -> 0.10.0
Date: Sun, 30 Aug 2026 23:44:35 +0000
Message-ID: <558196.patch.c1ae62e0f929@nixpkgs.nixlore.dev>
In-Reply-To: <558196@nixpkgs.nixlore.dev>
References: <558196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558196/commits/c1ae62e0f929f9dc2599a3429cc075ce8331a727
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsongrep/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/jsongrep/package.nix b/pkgs/by-name/js/jsongrep/package.nix
index fc52618785bb..6faebb7f6069 100644
--- a/pkgs/by-name/js/jsongrep/package.nix
+++ b/pkgs/by-name/js/jsongrep/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jsongrep";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "micahkepe";
     repo = "jsongrep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rDt4jtrC+KuPKdEoReVWW8R9/sKBnalnRuB4bj1tzas=";
+    hash = "sha256-ui5mHYu8CCeJf5hfUMAZe0MiIqB8IskxxUsy77aDNZc=";
   };
 
-  cargoHash = "sha256-VJ8ZB3oVppMRsSvpVOF1SIvOtI0rcS8elJEweoum/lY=";
+  cargoHash = "sha256-MK4NtLZK3uzyEEQpGXJuoXLRitIpiZKSzkBqDXzbcY8=";
 
   nativeBuildInputs = [ installShellFiles ];
 
