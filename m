From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-nats-exporter: 0.15.0 -> 0.20.2
Date: Wed, 07 Oct 2026 16:21:44 +0000
Message-ID: <571400.patch.6fac5ca3adb5@nixpkgs.nixlore.dev>
In-Reply-To: <571400@nixpkgs.nixlore.dev>
References: <571400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571400/commits/6fac5ca3adb59ddc8b587496ac5e7d078a613019
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-nats-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-nats-exporter/package.nix b/pkgs/by-name/pr/prometheus-nats-exporter/package.nix
index e515f34a5e50..afefda630b22 100644
--- a/pkgs/by-name/pr/prometheus-nats-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-nats-exporter/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "prometheus-nats-exporter";
-  version = "0.15.0";
+  version = "0.20.2";
 
   src = fetchFromGitHub {
     owner = "nats-io";
     repo = "prometheus-nats-exporter";
     rev = "v${version}";
-    sha256 = "sha256-siucc55qi1SS2R07xgxh25CWYjxncUqvzxo0XoIPyOo=";
+    sha256 = "sha256-+5X4qWlVMMbsyHZgVeRaxpyOsyfSYXgdWv2cNu9PMRQ=";
   };
 
-  vendorHash = "sha256-vRUPLKxwVTt3t8UpsSH4yMCIShpYhYI6j7AEmlyOADs=";
+  vendorHash = "sha256-07cltrtsiSzIh9C5exVApbm8QtKqD2RK7w753e34pCE=";
 
   preCheck = ''
     # Fix `insecure algorithm SHA1-RSA` problem
