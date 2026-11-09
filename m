From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.bambu_lab: 2.2.26 -> 2.3.0
Date: Mon, 09 Nov 2026 13:32:11 +0000
Message-ID: <585459.patch.c73d38df03bd@nixpkgs.nixlore.dev>
In-Reply-To: <585459@nixpkgs.nixlore.dev>
References: <585459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585459/commits/c73d38df03bdc069e107420731e41495d962a96f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/bambu_lab/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix b/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix
index a891d7d60a0f..5cafbec6b439 100644
--- a/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix
@@ -14,13 +14,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "greghesp";
   domain = "bambu_lab";
-  version = "2.2.26";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "ha-bambulab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9KsIzem7BjImUW+BTnAUYJ7CnU5bFpet7D2HhmOwTbA=";
+    hash = "sha256-FqN+CKS17fv3f3AoqUxEGhjLXvTIWRcDPmrOHWLEpiI=";
   };
 
   dependencies = [ beautifulsoup4 ];
