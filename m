From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-dnscollector: 3.3.7 -> 3.3.8
Date: Sat, 28 Nov 2026 11:59:30 +0000
Message-ID: <594549.patch.3aa10cb543f1@nixpkgs.nixlore.dev>
In-Reply-To: <594549@nixpkgs.nixlore.dev>
References: <594549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594549/commits/3aa10cb543f1cc17e7d7e330fc3850d5ffd03c91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-dnscollector/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-dnscollector/package.nix b/pkgs/by-name/go/go-dnscollector/package.nix
index 6f278e55ec12..4be41a7e213f 100644
--- a/pkgs/by-name/go/go-dnscollector/package.nix
+++ b/pkgs/by-name/go/go-dnscollector/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-dnscollector";
-  version = "3.3.7";
+  version = "3.3.8";
 
   src = fetchFromGitHub {
     owner = "dmachard";
     repo = "DNS-collector";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JtxJmhJ52di+JfXQXnE09au0NPn/TaINvxtqIdGpyH8=";
+    hash = "sha256-IpfNgkx5h/7nIKeiyMaZLxNVCh/hnBk0L8hS6V8EW4w=";
   };
 
-  vendorHash = "sha256-wKyVLFerCwG14ploz+wHclwaVB1oNm8CW8w1+WaRBaY=";
+  vendorHash = "sha256-dS8bKG7K2tD7JUq3gLG7J8V8SPccSUjr7KOP8Q/v7g0=";
 
   subPackages = [ "." ];
 
