From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpu-burn: add GaetanLepage to maintainers
Date: Thu, 12 Mar 2026 17:32:11 +0000
Message-ID: <499323.patch.cc2feee04996@nixpkgs.nixlore.dev>
In-Reply-To: <499323@nixpkgs.nixlore.dev>
References: <499323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499323/commits/cc2feee049965301412ae2c011a3573cdf9e343d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpu-burn/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpu-burn/package.nix b/pkgs/by-name/gp/gpu-burn/package.nix
index 6b3637508421..6656b62a626c 100644
--- a/pkgs/by-name/gp/gpu-burn/package.nix
+++ b/pkgs/by-name/gp/gpu-burn/package.nix
@@ -84,7 +84,10 @@ backendStdenv.mkDerivation {
     homepage = "http://wili.cc/blog/gpu-burn.html";
     license = lib.licenses.bsd2;
     mainProgram = "gpu_burn";
-    maintainers = with lib.maintainers; [ connorbaker ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      connorbaker
+    ];
     platforms = optionals cudaSupport lib.platforms.linux;
   };
 }
