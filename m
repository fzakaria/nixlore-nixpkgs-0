From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kdePackages.kamoso: mark broken for now
Date: Thu, 14 Aug 2025 14:30:15 +0000
Message-ID: <433694.patch.2eb349d2f5c9@nixpkgs.nixlore.dev>
In-Reply-To: <433694@nixpkgs.nixlore.dev>
References: <433694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433694/commits/2eb349d2f5c98bb4ce6bc628c6c985312b2bd640
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kamoso/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/kde/gear/kamoso/default.nix b/pkgs/kde/gear/kamoso/default.nix
index f6d841900521..a760428ae134 100644
--- a/pkgs/kde/gear/kamoso/default.nix
+++ b/pkgs/kde/gear/kamoso/default.nix
@@ -15,4 +15,7 @@ mkKdeDerivation {
   preFixup = ''
     qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
   '';
+
+  # requires newer GStreamer
+  meta.broken = true;
 }
