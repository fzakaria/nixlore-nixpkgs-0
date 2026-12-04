From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] fmt_12: 12.2.0 -> 12.2.1
Date: Fri, 04 Dec 2026 11:45:04 +0000
Message-ID: <597473.patch.dadb69c41d55@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/dadb69c41d55c6ccea7ec83bce1cfd9c037b105d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114504.JxtEI5KRxr0hem2XCsTGnLaBku_A0pnbECrzV6I6o3Y@z>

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
