From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wechat: remove mitigated vulnerability
Date: Wed, 11 Feb 2026 04:52:52 +0000
Message-ID: <489319.patch.a8c00aa0acda@nixpkgs.nixlore.dev>
In-Reply-To: <489319@nixpkgs.nixlore.dev>
References: <489319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489319/commits/a8c00aa0acdaf0749bd347d55ad7635c799b327e
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wechat/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index 546fda69a0d8..4fe5afe4f9d3 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -23,12 +23,6 @@ let
       "aarch64-linux"
       "x86_64-linux"
     ];
-    knownVulnerabilities = lib.optional stdenvNoCC.hostPlatform.isLinux ''
-      CWE-78: Clicking on a file attachment whose name contains backtick-quoted
-      commands will cause it to be executed.
-
-      Reference: https://archive.ph/A5McZ (Chinese)
-    '';
   };
 
   sources =
