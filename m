From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-slurm-exporter: 0.20 -> 0.24
Date: Sat, 17 Oct 2026 20:22:26 +0000
Message-ID: <575380.patch.ddb1177ed339@nixpkgs.nixlore.dev>
In-Reply-To: <575380@nixpkgs.nixlore.dev>
References: <575380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575380/commits/ddb1177ed339975c021c55737c3d0b7d7dd5ea4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-slurm-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-slurm-exporter/package.nix b/pkgs/by-name/pr/prometheus-slurm-exporter/package.nix
index a3c58246676b..df5d13d8476a 100644
--- a/pkgs/by-name/pr/prometheus-slurm-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-slurm-exporter/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "prometheus-slurm-exporter";
-  version = "0.20";
+  version = "0.24";
 
   src = fetchFromGitHub {
     owner = "vpenso";
     repo = "prometheus-slurm-exporter";
     tag = finalAttrs.version;
-    hash = "sha256-KS9LoDuLQFq3KoKpHd8vg1jw20YCNRJNJrnBnu5vxvs=";
+    hash = "sha256-WWAioKaK8qxKgQTxn89rslW8OMvNRuOV6GSWu2XA7w4=";
   };
 
-  vendorHash = "sha256-A1dd9T9SIEHDCiVT2UwV6T02BSLh9ej6LC/2l54hgwI=";
+  vendorHash = "sha256-TCMYaCRR62dBbJD/lZ6vVd0jM0gfJjkjJJaI8lCiND0=";
 
   # Needs a working slurm environment during test
   doCheck = false;
