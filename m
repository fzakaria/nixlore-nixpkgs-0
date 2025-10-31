From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] perf_data_converter: update deps hash for bazel_7 7.7.2
Date: Fri, 31 Oct 2025 18:53:37 +0000
Message-ID: <457326.patch.41a8f88a4577@nixpkgs.nixlore.dev>
In-Reply-To: <457326@nixpkgs.nixlore.dev>
References: <457326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457326/commits/41a8f88a457743fb532af53992c3061f49b7eadd
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/pe/perf_data_converter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/perf_data_converter/package.nix b/pkgs/by-name/pe/perf_data_converter/package.nix
index d602f6b51cb0..29665fc3fa73 100644
--- a/pkgs/by-name/pe/perf_data_converter/package.nix
+++ b/pkgs/by-name/pe/perf_data_converter/package.nix
@@ -41,8 +41,8 @@ buildBazelPackage {
     '';
     hash =
       {
-        aarch64-linux = "sha256-BlNTjS78QNuoiyIUFDmY5HeqIRJRVZQfrk5Y7+Q2DGo=";
-        x86_64-linux = "sha256-jOepM+Lor5RRIQEmdkwf3IJ1AAfbVq2VjMuwqjyfOio=";
+        aarch64-linux = "sha256-x2Bzxezw2i8J0XbQ0Yc/TnMfibVbct/auCM32d769wo=";
+        x86_64-linux = "sha256-ctOS4WR9QrHNvKMba5qkfG+Kw7GAhSLj9tCgzG12moI=";
       }
       .${system} or (throw "No hash for system: ${system}");
   };
