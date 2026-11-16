From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmt_12: 12.2.0 -> 12.2.1
Date: Mon, 16 Nov 2026 05:20:34 +0000
Message-ID: <588900.patch.28e115de16af@nixpkgs.nixlore.dev>
In-Reply-To: <588900@nixpkgs.nixlore.dev>
References: <588900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588900/commits/28e115de16af49a74d3752093e8be460f8da9036
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/fmtlib/fmt/releases/tag/12.2.1
diff: https://github.com/fmtlib/fmt/compare/12.2.0...12.2.1
---
 pkgs/development/libraries/fmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index fdbfdc4eb859..97752af22c0b 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -105,8 +105,8 @@ in
   };
 
   fmt_12 = generic {
-    version = "12.2.0";
-    hash = "sha256-Tc7PmNxUv7ajw6GaHPGEEtrD/fl6is7RB8TPestJa1o=";
+    version = "12.2.1";
+    hash = "sha256-KBksENAI5rkGRup04ni+CGbqb/F2uMGyUqiupHhii5M=";
 
     patches = [
       # fix build on 32-bit targets
