From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-postgres-exporter: 0.21.0 -> 0.21.1
Date: Sun, 29 Nov 2026 07:18:57 +0000
Message-ID: <594922.patch.bfcfd7b76482@nixpkgs.nixlore.dev>
In-Reply-To: <594922@nixpkgs.nixlore.dev>
References: <594922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594922/commits/bfcfd7b764824748d71e7253c9f39f5ed279f35c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-postgres-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-postgres-exporter/package.nix b/pkgs/by-name/pr/prometheus-postgres-exporter/package.nix
index cb3a3a1d2dc4..0d19823e27ab 100644
--- a/pkgs/by-name/pr/prometheus-postgres-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-postgres-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "postgres_exporter";
-  version = "0.21.0";
+  version = "0.21.1";
 
   src = fetchFromGitHub {
     owner = "prometheus-community";
     repo = "postgres_exporter";
     rev = "v${version}";
-    sha256 = "sha256-04w7hr0p0Zh9IiuqYEELIWbRNu9j2HrybjQPVI37uKg=";
+    sha256 = "sha256-gX/8KEROLVLe3t3uewsUg5Rz/iExWPiqSVcwfYVaF2Y=";
   };
 
-  vendorHash = "sha256-PGcnhJkFf0+jyjsJ4ebxR2hM1LGcNzyAWOsqWuPudTU=";
+  vendorHash = "sha256-C/Jk6ZxLGpUI4Kyc0mwokSksNYMqj4zhZkGyzNwJFic=";
 
   ldflags =
     let
