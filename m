From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/56] nixos/fluxer: remove trailing dots on enableOptions
Date: Wed, 14 Oct 2026 17:11:17 +0000
Message-ID: <574069.patch.94f71ff638df@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/94f71ff638df28a452d8df2175d7201d8dcf3769
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/fluxer/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
index f2ccfbb0d486..faffcb438fff 100644
--- a/nixos/modules/services/web-apps/fluxer/default.nix
+++ b/nixos/modules/services/web-apps/fluxer/default.nix
@@ -623,19 +623,19 @@ in
         If postgres is enabled, then local services will attempt
         to connect via unix socket using peer authentication. If
         you would like to deviate from this, please configure
-        postgres manually.  
+        postgres manually
       '';
       valkey.enable = lib.mkEnableOption ''
         Valkey for use with fluxer.
 
         This internally uses the redis module with a package override
         for valkey. If you have other redis instances running, consider
-        leaving this option disabled and configuring valkey manually.
+        leaving this option disabled and configuring valkey manually
       '';
       meilisearch = {
-        enable = lib.mkEnableOption "Meilisearch for use with fluxer.";
+        enable = lib.mkEnableOption "Meilisearch for use with fluxer";
       };
-      seaweedfs.enable = lib.mkEnableOption "SeaweedFS for use with fluxer.";
+      seaweedfs.enable = lib.mkEnableOption "SeaweedFS for use with fluxer";
       livekit = {
         enable = lib.mkEnableOption "Livekit for use with fluxer";
       };
