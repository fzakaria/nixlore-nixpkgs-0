From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-pushgateway: 1.11.4 -> 1.11.5
Date: Mon, 26 Oct 2026 02:43:17 +0000
Message-ID: <579057.patch.eee72dc2ff09@nixpkgs.nixlore.dev>
In-Reply-To: <579057@nixpkgs.nixlore.dev>
References: <579057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579057/commits/eee72dc2ff097e0d61cb3479885a8f4ce235cf31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-pushgateway/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-pushgateway/package.nix b/pkgs/by-name/pr/prometheus-pushgateway/package.nix
index 9aeaf149a3d2..c2d61ee0ed6d 100644
--- a/pkgs/by-name/pr/prometheus-pushgateway/package.nix
+++ b/pkgs/by-name/pr/prometheus-pushgateway/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pushgateway";
-  version = "1.11.4";
+  version = "1.11.5";
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "pushgateway";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-fVM47A4vmkmzpR6pi/WEkFGEJ1eBW9liA7Yqqug/qMQ=";
+    sha256 = "sha256-gL6WFUxr7D2KXq2+g+wlZXNxHKImtLtLrTFV0mz8+bU=";
   };
 
-  vendorHash = "sha256-dIMUZNKnsdEWujmYzowQNeEEB6yxiGxxUbIAAal3bFc=";
+  vendorHash = "sha256-kO2IkJsbbokA80XlUgdpIGHNW4i4B1KxTaJx71rx6Lo=";
 
   ldflags = [
     "-s"
