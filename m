From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] perf_data_converter: update bazel_7 deps fod
Date: Thu, 02 Apr 2026 19:50:05 +0000
Message-ID: <506108.patch.60c2982955a7@nixpkgs.nixlore.dev>
In-Reply-To: <506108@nixpkgs.nixlore.dev>
References: <506108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506108/commits/60c2982955a708baa03d6c29de21341872cf6a29
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perf_data_converter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/perf_data_converter/package.nix b/pkgs/by-name/pe/perf_data_converter/package.nix
index d602f6b51cb0..40d465119b61 100644
--- a/pkgs/by-name/pe/perf_data_converter/package.nix
+++ b/pkgs/by-name/pe/perf_data_converter/package.nix
@@ -41,8 +41,8 @@ buildBazelPackage {
     '';
     hash =
       {
-        aarch64-linux = "sha256-BlNTjS78QNuoiyIUFDmY5HeqIRJRVZQfrk5Y7+Q2DGo=";
-        x86_64-linux = "sha256-jOepM+Lor5RRIQEmdkwf3IJ1AAfbVq2VjMuwqjyfOio=";
+        aarch64-linux = "sha256-c5jrqJ+biUSMMa+O9zgZ6HMyMOwgV2NsTGWIj20/MiI=";
+        x86_64-linux = "sha256-F9Hj/owWJ7IhKZO9Fxhktlc/H0tEOD++RagD5hscqnQ=";
       }
       .${system} or (throw "No hash for system: ${system}");
   };
