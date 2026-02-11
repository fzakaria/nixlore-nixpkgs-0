From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wechat-uos: remove mitigated vulnerability
Date: Wed, 11 Feb 2026 04:52:53 +0000
Message-ID: <489319.patch.cf316277595f@nixpkgs.nixlore.dev>
In-Reply-To: <489319@nixpkgs.nixlore.dev>
References: <489319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489319/commits/cf316277595fc1f3627da1d745e8a50bff55e06a
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wechat-uos/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 2438b13e452d..f6c89f75e50e 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -194,14 +194,6 @@ let
           xddxdd
         ];
         mainProgram = "wechat-uos";
-        knownVulnerabilities = [
-          ''
-            CWE-78: Clicking on a file attachment whose name contains backtick-quoted
-            commands will cause it to be executed.
-
-            Reference: https://archive.ph/A5McZ (Chinese)
-          ''
-        ];
       };
     };
 in
