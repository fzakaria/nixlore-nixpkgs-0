From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chkbit: 6.5.0 -> 6.6.0
Date: Wed, 04 Mar 2026 20:58:54 +0000
Message-ID: <496697.patch.90ff614ce56f@nixpkgs.nixlore.dev>
In-Reply-To: <496697@nixpkgs.nixlore.dev>
References: <496697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496697/commits/90ff614ce56f3c53bf4184f8d105633f2593f9aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chkbit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chkbit/package.nix b/pkgs/by-name/ch/chkbit/package.nix
index 057faa190d33..08744f5e08ae 100644
--- a/pkgs/by-name/ch/chkbit/package.nix
+++ b/pkgs/by-name/ch/chkbit/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "chkbit";
-  version = "6.5.0";
+  version = "6.6.0";
 
   src = fetchFromGitHub {
     owner = "laktak";
     repo = "chkbit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zf5UNpTsdTRym9B2xfuRIBl4Mpv97K+4VVbVPTEWFms=";
+    hash = "sha256-mdcksmbwEYNtY+2Hl1Lg1OG7OjG5tW1KYNVmPEhEnDE=";
   };
 
   vendorHash = "sha256-hiXn7LmO4bYti9iufonQSLM1G0BZGB8u0QRqSYBvxNc=";
