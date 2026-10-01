From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kanidm_1_9: mark as unsupported
Date: Thu, 01 Oct 2026 21:07:11 +0000
Message-ID: <569179.patch.88ba7772cb0d@nixpkgs.nixlore.dev>
In-Reply-To: <569179@nixpkgs.nixlore.dev>
References: <569179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569179/commits/88ba7772cb0de2ebb6908a626868253f2e0e6703
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/kanidm/1_9.nix | 2 +-
 pkgs/top-level/release.nix  | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/kanidm/1_9.nix b/pkgs/servers/kanidm/1_9.nix
index 12a749448345..330ac479d431 100644
--- a/pkgs/servers/kanidm/1_9.nix
+++ b/pkgs/servers/kanidm/1_9.nix
@@ -2,5 +2,5 @@ import ./generic.nix {
   version = "1.9.4";
   hash = "sha256-sz4jbnaRU+mUCBwxODMGkKnk9DMAmD6cyPyCbYp6aOQ=";
   cargoHash = "sha256-1U262qRtYzRTQZLNF027LlCASCvbxmuBvZJpDPnI/vU=";
-  eolDate = "2026-05-31";
+  unsupported = true;
 }
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index a6b22fba574e..d1640f95b95a 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -46,6 +46,8 @@
         "olm-3.2.16" # see PR #347899
         "kanidm_1_8-1.8.6"
         "kanidmWithSecretProvisioning_1_8-1.8.6"
+        "kanidm_1_9-1.9.4"
+        "kanidmWithSecretProvisioning_1_9-1.9.4"
       ];
     };
 
