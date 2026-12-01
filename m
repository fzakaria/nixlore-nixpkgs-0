From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trivy: 0.76.2 -> 0.77.0
Date: Tue, 01 Dec 2026 15:12:05 +0000
Message-ID: <596141.patch.221358bb9bdc@nixpkgs.nixlore.dev>
In-Reply-To: <596141@nixpkgs.nixlore.dev>
References: <596141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596141/commits/221358bb9bdc50dedd21e5ab888ab3058d789cbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trivy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trivy/package.nix b/pkgs/by-name/tr/trivy/package.nix
index adf8e91db933..c616a6875323 100644
--- a/pkgs/by-name/tr/trivy/package.nix
+++ b/pkgs/by-name/tr/trivy/package.nix
@@ -10,19 +10,19 @@
 
 buildGo127Module (finalAttrs: {
   pname = "trivy";
-  version = "0.76.2";
+  version = "0.77.0";
 
   src = fetchFromGitHub {
     owner = "aquasecurity";
     repo = "trivy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yG7YCGPxSBjtPwvqOZURqPChzcHKG7q63XAgdA8QfQA=";
+    hash = "sha256-ukyrvDvjTu9SZeP9dAX0EVPy/xwpcwg5mf5Os0Jzyi0=";
   };
 
   # Hash mismatch on across Linux and Darwin
   proxyVendor = true;
 
-  vendorHash = "sha256-qF280cc4PfdcVW37ddC6AmQp/FZfYrQFau8w3D2IAb0=";
+  vendorHash = "sha256-khUhBngLiZwt1/BAe/55hodjbkRzvdued6FHdB6+uF8=";
 
   subPackages = [ "cmd/trivy" ];
 
