From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] fmt_12: 12.2.0 -> 12.2.1
Date: Wed, 25 Nov 2026 06:29:59 +0000
Message-ID: <592855.patch.fe867d3dbc6b@nixpkgs.nixlore.dev>
In-Reply-To: <592855@nixpkgs.nixlore.dev>
References: <592855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592855/commits/fe867d3dbc6b6a67212000eed4f2eb4a66cbb123
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/fmtlib/fmt/releases/tag/12.2.1
diff: https://github.com/fmtlib/fmt/compare/12.2.0...12.2.1
(cherry picked from commit 28e115de16af49a74d3752093e8be460f8da9036)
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
