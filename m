From: "Christian Friedow" <christian@friedow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] gitleaks: add friedow as a maintainer
Date: Fri, 28 Nov 2025 22:25:10 +0000
Message-ID: <466080.patch.76ecf9c8784f@nixpkgs.nixlore.dev>
In-Reply-To: <466080@nixpkgs.nixlore.dev>
References: <466080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466080/commits/76ecf9c8784fc672d8ce2be19bfcd2c2bd99d28e
X-GitHub-Login: DomagojAlaber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitleaks/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitleaks/package.nix b/pkgs/by-name/gi/gitleaks/package.nix
index 91a32b6de33f..324ac16cec7c 100644
--- a/pkgs/by-name/gi/gitleaks/package.nix
+++ b/pkgs/by-name/gi/gitleaks/package.nix
@@ -55,7 +55,10 @@ buildGoModule rec {
     homepage = "https://github.com/zricethezav/gitleaks";
     changelog = "https://github.com/zricethezav/gitleaks/releases/tag/v${version}";
     license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      fab
+      friedow
+    ];
     mainProgram = "gitleaks";
   };
 }
