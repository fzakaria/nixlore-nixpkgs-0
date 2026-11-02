From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] mongodb-compass: 1.49.15 -> 1.53.1
Date: Mon, 02 Nov 2026 13:11:50 +0000
Message-ID: <582228.patch.00a5874d052a@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/00a5874d052a42919e9438ccf857a00834ae1eaf
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix CVE-2026-115929 on release-26.05.

Adapt the backport to 1.49.15 and retain x86_64-darwin support with
the upstream 1.53.1 binary and hash.

(cherry picked from commit 5a69fd4f3472d486861d0334d1a926b15ffd16cb)

Assisted-by: Codex (GPT-6-Astra)
---
 pkgs/by-name/mo/mongodb-compass/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index 7125484509e7..b857e8d33d3d 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -52,7 +52,7 @@
 
 let
   pname = "mongodb-compass";
-  version = "1.49.15";
+  version = "1.53.1";
 
   selectSystem =
     attrs:
@@ -67,9 +67,9 @@ let
       }
     }";
     hash = selectSystem {
-      x86_64-linux = "sha256-dYZHCW4wMCZ08vmlnOEx3MKy4XDomnSO7UCiNU5a2Vs=";
-      x86_64-darwin = "sha256-/NUh4dIyrLgVP/ZqmFMXAMFR5SXsxHUaHBTO4jaqu7I=";
-      aarch64-darwin = "sha256-8kT0gmUrf8QGpKsKXOqJLU3yKPWmLsrKjkrOnM2knJo=";
+      x86_64-linux = "sha256-oPjZTbqr3oA9s0wJFEmcOqYykYxf8/02WyA/W134JSU=";
+      x86_64-darwin = "sha256-NQC/RGzW1aqbTksGVUJuD7HKymzKodGRfGEWrIn11dw=";
+      aarch64-darwin = "sha256-Aqvu1XiCMtBHPnfUmBLKUwwhrEg5KLjlChyK0wkEShs=";
     };
   };
 
