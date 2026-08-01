From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deploy-rs: 0-unstable-2026-02-02 -> 0-unstable-2026-07-31
Date: Sat, 01 Aug 2026 04:00:32 +0000
Message-ID: <547959.patch.f8cf1b316622@nixpkgs.nixlore.dev>
In-Reply-To: <547959@nixpkgs.nixlore.dev>
References: <547959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547959/commits/f8cf1b31662283e7914da62552e2ce099aaf3994
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/serokell/deploy-rs/compare/77c906c0ba56aabdbc72041bf9111b565cdd6171...b974715a27b49fadbf3bf6d85e26bcb3109daa6d
---
 pkgs/by-name/de/deploy-rs/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/deploy-rs/package.nix b/pkgs/by-name/de/deploy-rs/package.nix
index 2d72b105f287..72a963948eb9 100644
--- a/pkgs/by-name/de/deploy-rs/package.nix
+++ b/pkgs/by-name/de/deploy-rs/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "deploy-rs";
-  version = "0-unstable-2026-02-02";
+  version = "0-unstable-2026-07-31";
 
   src = fetchFromGitHub {
     owner = "serokell";
     repo = "deploy-rs";
-    rev = "77c906c0ba56aabdbc72041bf9111b565cdd6171";
-    hash = "sha256-hwsYgDnby50JNVpTRYlF3UR/Rrpt01OrxVuryF40CFY=";
+    rev = "b974715a27b49fadbf3bf6d85e26bcb3109daa6d";
+    hash = "sha256-anlq3YQDCsNrkNlu3HTg4dEIpRugwnyAVUxoPcBmA/U=";
   };
 
-  cargoHash = "sha256-9O93YTEz+e2oxenE0gwxsbz55clbKo9+37yVOqz7ErE=";
+  cargoHash = "sha256-ONGMdmkKGPJ+6KF2hkZQBefkug/C5ZEqPidKR6OkCbU=";
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
