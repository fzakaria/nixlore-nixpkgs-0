From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mboxshell: 0.9.0 -> 1.0.0
Date: Sat, 10 Oct 2026 09:34:50 +0000
Message-ID: <572431.patch.fac84cb4ed8b@nixpkgs.nixlore.dev>
In-Reply-To: <572431@nixpkgs.nixlore.dev>
References: <572431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572431/commits/fac84cb4ed8b2d95fb9af1225733f931f985f77a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mboxshell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mb/mboxshell/package.nix b/pkgs/by-name/mb/mboxshell/package.nix
index fd9588353dc3..af650414d82d 100644
--- a/pkgs/by-name/mb/mboxshell/package.nix
+++ b/pkgs/by-name/mb/mboxshell/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mboxshell";
-  version = "0.9.0";
+  version = "1.0.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dcarrero";
     repo = "mboxshell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yLjlLIjGIoP26zR7ZcyWxy2si97ExWAhbpzMZ49i384=";
+    hash = "sha256-/LqV4AEVD1NtR+GzNvArIblt/v/YhAb3mtrSEhNyEqQ=";
   };
 
-  cargoHash = "sha256-cRs8fd5womtL9+IJZhhpa9LucS1PvtiASIakaaH1ym8=";
+  cargoHash = "sha256-b2YlBK1CjCQLhlLBvVP5EnN40/493tPxwX0kcZ4FqTU=";
 
   nativeBuildInputs = [ installShellFiles ];
 
