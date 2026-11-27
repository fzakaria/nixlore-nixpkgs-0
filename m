From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-mongodb-exporter: 0.54.0 -> 0.55.0
Date: Fri, 27 Nov 2026 06:27:57 +0000
Message-ID: <593986.patch.94d7b7bc8c48@nixpkgs.nixlore.dev>
In-Reply-To: <593986@nixpkgs.nixlore.dev>
References: <593986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593986/commits/94d7b7bc8c483c4a888f8d188f5e99e96963f957
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-mongodb-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-mongodb-exporter/package.nix b/pkgs/by-name/pr/prometheus-mongodb-exporter/package.nix
index 76012aafa135..05f5407f5e13 100644
--- a/pkgs/by-name/pr/prometheus-mongodb-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-mongodb-exporter/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "mongodb_exporter";
-  version = "0.54.0";
+  version = "0.55.0";
 
   src = fetchFromGitHub {
     owner = "percona";
     repo = "mongodb_exporter";
     rev = "v${version}";
-    hash = "sha256-sZlv5uAyLFMhS1VN7TYnGfoiGJoEQDxbUEdgR9Mj30U=";
+    hash = "sha256-Avcw3zDCOvLXTX543QWV85ToGuTox23rKcEBr5tQr28=";
   };
 
-  vendorHash = "sha256-qao7oQjZ15FzhwQWaqdblsTRbZpzvFlSfJas2MyOXZI=";
+  vendorHash = "sha256-osZ9M8BNkMBrGHj1Xe7GMvAtxlpR4hNNlDaAmOXw3w4=";
 
   buildInputs = lib.optionals withGssapi [ krb5 ];
 
