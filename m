From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paqet: 1.0.0-alpha.20 -> 1.0.0-alpha.21
Date: Sun, 08 Nov 2026 05:04:03 +0000
Message-ID: <584830.patch.0b7a2022163e@nixpkgs.nixlore.dev>
In-Reply-To: <584830@nixpkgs.nixlore.dev>
References: <584830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584830/commits/0b7a2022163e110000ddb138d6a2cdaf5fe7fabc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paqet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paqet/package.nix b/pkgs/by-name/pa/paqet/package.nix
index 290cd43e6388..4fd05bda6771 100644
--- a/pkgs/by-name/pa/paqet/package.nix
+++ b/pkgs/by-name/pa/paqet/package.nix
@@ -9,15 +9,15 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "paqet";
-  version = "1.0.0-alpha.20";
+  version = "1.0.0-alpha.21";
   src = fetchFromGitHub {
     owner = "hanselime";
     repo = "paqet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zBBs2n4wD82xiiwWUlqRtHqRsNOH4B3s+2ssr5FugWo=";
+    hash = "sha256-NxJ4bSMXmG1s/qhjux5nAZ+sU9fH8YjW3lp6CCDRock=";
   };
 
-  vendorHash = "sha256-E83qbdQ/OFT7gVPwU4fGvFC7bDDiRVt5e07dA7yJmAY=";
+  vendorHash = "sha256-0LWsN8c7RWMBL2EOzK/uQKFSXozRwfMFYtCNxf8zPnY=";
 
   nativeBuildInputs = [ installShellFiles ];
   buildInputs = [ libpcap ];
