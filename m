From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] kdePackages.kamoso: mark broken for now
Date: Sun, 10 Aug 2025 10:36:55 +0000
Message-ID: <432489.patch.595f96a67555@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/595f96a67555f39a35d4fbaf1e374b4bf738b8af
X-GitHub-Login: vcunat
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
