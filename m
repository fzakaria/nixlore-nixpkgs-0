From: "Leon Klingele" <git@leonklingele.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] golangci-lint: 2.6.2 -> 2.7.0
Date: Wed, 03 Dec 2025 22:18:45 +0000
Message-ID: <467628.patch.f0e70e0a6136@nixpkgs.nixlore.dev>
In-Reply-To: <467628@nixpkgs.nixlore.dev>
References: <467628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467628/commits/f0e70e0a61367ea9d8ff3e3bd59875fc3cb9eeaf
X-GitHub-Login: leonklingele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golangci-lint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/golangci-lint/package.nix b/pkgs/by-name/go/golangci-lint/package.nix
index 406ac4e78283..b9ee8a62bc31 100644
--- a/pkgs/by-name/go/golangci-lint/package.nix
+++ b/pkgs/by-name/go/golangci-lint/package.nix
@@ -14,16 +14,16 @@
 
 buildGo125Module (finalAttrs: {
   pname = "golangci-lint";
-  version = "2.6.2";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "golangci";
     repo = "golangci-lint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E/qubcF5AFgWicszZcGNBlRLYqk0ZpGilR1LNw7bO/c=";
+    hash = "sha256-XBBHJBmITURJZ7vqewdFnnRSyIeWitKxfZ3GNHqDehE=";
   };
 
-  vendorHash = "sha256-KuTACpyMqq3h2MXfJ3wuD+9Z803sXROLfxtZXCbX1RA=";
+  vendorHash = "sha256-PW0Aw5hU2FroEqaqfl0329iF7FpjG2/tKdL75Tg+9pE=";
 
   subPackages = [ "cmd/golangci-lint" ];
 
