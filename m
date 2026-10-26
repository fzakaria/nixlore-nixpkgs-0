From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_0_16.spam-filter: 3.0.2 -> 3.0.3
Date: Mon, 26 Oct 2026 17:55:01 +0000
Message-ID: <579317.patch.8669ec20a80d@nixpkgs.nixlore.dev>
In-Reply-To: <579317@nixpkgs.nixlore.dev>
References: <579317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579317/commits/8669ec20a80d4ed4de6d67bbf3c0ce940c7f7f16
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/spam-filter/compare/v3.0.2...v3.0.3
* changelog: https://github.com/stalwartlabs/spam-filter/releases/tag/v3.0.3
---
 pkgs/by-name/st/stalwart_0_16/spam-filter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_0_16/spam-filter.nix b/pkgs/by-name/st/stalwart_0_16/spam-filter.nix
index dd0ac516bde7..371720e0c9d2 100644
--- a/pkgs/by-name/st/stalwart_0_16/spam-filter.nix
+++ b/pkgs/by-name/st/stalwart_0_16/spam-filter.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "spam-filter";
-  version = "3.0.2";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "spam-filter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dMHfVzSTP/J+ohBIOIXZ3eKPVK+gnLZ0ifq5/u2EBFE=";
+    hash = "sha256-guNyl8SpdCT2gM+kA0vqN/JIUCqD7T1yPtbzUh6n37w=";
   };
 
   __structuredAttrs = true;
