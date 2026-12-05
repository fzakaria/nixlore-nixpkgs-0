From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kamal-proxy: 0.10.3 -> 0.10.4
Date: Sat, 05 Dec 2026 02:24:53 +0000
Message-ID: <597763.patch.8f4bf63cce60@nixpkgs.nixlore.dev>
In-Reply-To: <597763@nixpkgs.nixlore.dev>
References: <597763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597763/commits/8f4bf63cce60174b2438ebe057af23d39f25a2b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kamal-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kamal-proxy/package.nix b/pkgs/by-name/ka/kamal-proxy/package.nix
index fed8a69b1a4c..7ee47a4eb5de 100644
--- a/pkgs/by-name/ka/kamal-proxy/package.nix
+++ b/pkgs/by-name/ka/kamal-proxy/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "kamal-proxy";
-  version = "0.10.3";
+  version = "0.10.4";
 
   src = fetchFromGitHub {
     owner = "basecamp";
     repo = "kamal-proxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cx4ruglwWWhzbb+rdEz3iUXK1F3mhregz/QY/4YjjT0=";
+    hash = "sha256-DCRtFCqDTBP5TGuFDkXAw5GTZcHg50bZDo+VtkMUTEc=";
   };
 
-  vendorHash = "sha256-LQjpn5fKADbYPIsRshzdMNViw4j43hOdWeerB3GRRkY=";
+  vendorHash = "sha256-rsbYqhG6fbdYVtPZ8/xOwod1hUAZyL9gplFwlcOF0fs=";
 
   subPackages = [ "cmd/kamal-proxy" ];
 
