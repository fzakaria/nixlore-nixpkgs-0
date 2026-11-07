From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mc-monitor: 1.18.2 -> 1.18.3
Date: Sat, 07 Nov 2026 12:05:23 +0000
Message-ID: <584451.patch.76c65fb34870@nixpkgs.nixlore.dev>
In-Reply-To: <584451@nixpkgs.nixlore.dev>
References: <584451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584451/commits/76c65fb3487082d552d92aa8d27d86a78f2ed87f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mc-monitor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mc-monitor/package.nix b/pkgs/by-name/mc/mc-monitor/package.nix
index 1775d12ffea4..442160809533 100644
--- a/pkgs/by-name/mc/mc-monitor/package.nix
+++ b/pkgs/by-name/mc/mc-monitor/package.nix
@@ -8,18 +8,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "mc-monitor";
-  version = "1.18.2";
+  version = "1.18.3";
 
   src = fetchFromGitHub {
     owner = "itzg";
     repo = "mc-monitor";
     tag = finalAttrs.version;
-    hash = "sha256-juHtv/6IAueimFul0LdhrWUnomfhhWmiMp2gK0/MfT8=";
+    hash = "sha256-0BOoCgIP/T0uFZza3VBjS5FxlGQQVx1JIZiRN1Aemp4=";
   };
 
   __structuredAttrs = true;
 
-  vendorHash = "sha256-kbhQVMu7RZ5R2prQ5yVeIFA/QXl/vRwRdWGNlHkUg3A=";
+  vendorHash = "sha256-eH+QGA2lcNGy9RngZr7HYYRP6pcUHJdmKm7SmNUKlJk=";
 
   # Upstream tests require network access
   doCheck = false;
