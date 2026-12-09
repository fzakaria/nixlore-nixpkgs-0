From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-dnscollector: 3.3.8 -> 3.3.9
Date: Wed, 09 Dec 2026 21:07:39 +0000
Message-ID: <600021.patch.30828e3276f4@nixpkgs.nixlore.dev>
In-Reply-To: <600021@nixpkgs.nixlore.dev>
References: <600021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600021/commits/30828e3276f4c26588062d8980d884052684e630
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-dnscollector/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-dnscollector/package.nix b/pkgs/by-name/go/go-dnscollector/package.nix
index 4be41a7e213f..bb9f2f5b4b12 100644
--- a/pkgs/by-name/go/go-dnscollector/package.nix
+++ b/pkgs/by-name/go/go-dnscollector/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-dnscollector";
-  version = "3.3.8";
+  version = "3.3.9";
 
   src = fetchFromGitHub {
     owner = "dmachard";
     repo = "DNS-collector";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IpfNgkx5h/7nIKeiyMaZLxNVCh/hnBk0L8hS6V8EW4w=";
+    hash = "sha256-KElpwX7m1MmBI7SNI0dFlruSIXbKJXRTrq5UL4jkHJI=";
   };
 
-  vendorHash = "sha256-dS8bKG7K2tD7JUq3gLG7J8V8SPccSUjr7KOP8Q/v7g0=";
+  vendorHash = "sha256-/PPuipSWwxxn4pS3dyPoWNVdZpkMNwHSxZQQvegBCRo=";
 
   subPackages = [ "." ];
 
