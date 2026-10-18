From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.tests.cuda-library-samples: build on aarch64-linux
Date: Sun, 18 Oct 2026 08:32:50 +0000
Message-ID: <575529.patch.80d6759d432e@nixpkgs.nixlore.dev>
In-Reply-To: <575529@nixpkgs.nixlore.dev>
References: <575529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575529/commits/80d6759d432e3326eed9c02cc72cb2b77f1ea1ca
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 .../cuda-modules/packages/tests/cuda-library-samples.nix     | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/tests/cuda-library-samples.nix b/pkgs/development/cuda-modules/packages/tests/cuda-library-samples.nix
index f4085c255ce7..c1aef23a3731 100644
--- a/pkgs/development/cuda-modules/packages/tests/cuda-library-samples.nix
+++ b/pkgs/development/cuda-modules/packages/tests/cuda-library-samples.nix
@@ -43,7 +43,10 @@ let
         cuSPARSE, cuSOLVER, cuFFT, cuRAND, NPP and nvJPEG.
       '';
       license = lib.licenses.bsd3;
-      platforms = [ "x86_64-linux" ];
+      platforms = [
+        "aarch64-linux"
+        "x86_64-linux"
+      ];
       teams = [ lib.teams.cuda ];
     };
   });
