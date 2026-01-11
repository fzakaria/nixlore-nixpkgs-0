From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotest: 0.0.6 -> 0.0.7
Date: Sun, 11 Jan 2026 01:21:42 +0000
Message-ID: <478895.patch.afbd7aafb5f9@nixpkgs.nixlore.dev>
In-Reply-To: <478895@nixpkgs.nixlore.dev>
References: <478895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478895/commits/afbd7aafb5f941e1f87e8b12ecf513f0dfca30de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotest/package.nix b/pkgs/by-name/go/gotest/package.nix
index 4b9d4ba49fbf..773e97387a56 100644
--- a/pkgs/by-name/go/gotest/package.nix
+++ b/pkgs/by-name/go/gotest/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "gotest";
-  version = "0.0.6";
+  version = "0.0.7";
 
   src = fetchFromGitHub {
     owner = "rakyll";
     repo = "gotest";
     rev = "v${version}";
-    sha256 = "1v11ccrjghq7nsz0f91r17di14yixsw28vs0m3dwzwqkh1a20img";
+    sha256 = "sha256-i9kM421O8sbL4SSQrEeRbtDaqOCA1y22b7QCxvt4Oow=";
   };
 
-  vendorHash = "sha256-pVq6H1HoKqCMRfJg7FftRf3vh+BWZQe6cQAX+TBzKqw=";
+  vendorHash = "sha256-Zq8alVfojJbrzw3fpYnYDxAMc/rYO9WIuRb1OcNcBaw=";
 
   subPackages = [ "." ];
 
