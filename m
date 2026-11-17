From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-postgres-exporter: 0.20.1 -> 0.21.0
Date: Tue, 17 Nov 2026 17:42:27 +0000
Message-ID: <589595.patch.b0d03d89b70c@nixpkgs.nixlore.dev>
In-Reply-To: <589595@nixpkgs.nixlore.dev>
References: <589595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589595/commits/b0d03d89b70c47b892e170814acff0f393d30f86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-postgres-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-postgres-exporter/package.nix b/pkgs/by-name/pr/prometheus-postgres-exporter/package.nix
index 7b49ba0e5ee6..cb3a3a1d2dc4 100644
--- a/pkgs/by-name/pr/prometheus-postgres-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-postgres-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "postgres_exporter";
-  version = "0.20.1";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "prometheus-community";
     repo = "postgres_exporter";
     rev = "v${version}";
-    sha256 = "sha256-uTY26VyFjU7DLn/fseGG1jgIkUAO0cF4lyeFoZ+UC5o=";
+    sha256 = "sha256-04w7hr0p0Zh9IiuqYEELIWbRNu9j2HrybjQPVI37uKg=";
   };
 
-  vendorHash = "sha256-5Q24L+6/vBQRilr4+Ke/8XIFjWRVQ+s+QO2oyGTa+ek=";
+  vendorHash = "sha256-PGcnhJkFf0+jyjsJ4ebxR2hM1LGcNzyAWOsqWuPudTU=";
 
   ldflags =
     let
