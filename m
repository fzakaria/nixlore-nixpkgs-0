From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "lark-cli: 1.0.58 -> 1.0.83"
Date: Tue, 18 Aug 2026 15:36:52 +0000
Message-ID: <553971.patch.5027fba3b5f0@nixpkgs.nixlore.dev>
In-Reply-To: <553971@nixpkgs.nixlore.dev>
References: <553971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553971/commits/5027fba3b5f0905e9e9141bb36aa7e7bf4d5a1f3
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lark-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
index 37300392dacf..e485d848a2e1 100644
--- a/pkgs/by-name/la/lark-cli/package.nix
+++ b/pkgs/by-name/la/lark-cli/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "lark-cli";
-  version = "1.0.83";
+  version = "1.0.58";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "larksuite";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TFZiYaZvSfvnczmaFaVPNYEAPW5eueUanPqlkrhubGs=";
+    hash = "sha256-MqaxcmzX/79vM2EI8wD4ZAFsUfqWvPAovlpmuDP1IWU=";
   };
 
-  vendorHash = "sha256-VoLp1fCDMi/90swzURF7An1WzFB2ywYyXObYwrN5B0o=";
+  vendorHash = "sha256-M0/Y62Y+M/P1B/YIDjX5bEyB/GKihCWQakTWVd7zvBg=";
 
   subPackages = [ "." ];
 
