From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component-packages.nix
Date: Mon, 23 Mar 2026 05:54:12 +0000
Message-ID: <502419.patch.a1b092f75263@nixpkgs.nixlore.dev>
In-Reply-To: <502419@nixpkgs.nixlore.dev>
References: <502419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502419/commits/a1b092f75263ab6c10ffeb061d95c6c4f50737de
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index d5984440b7eb..a3365ee73819 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4090,7 +4090,8 @@
       ];
     "nanoleaf" =
       ps: with ps; [
-      ]; # missing inputs: aionanoleaf2
+        aionanoleaf2
+      ];
     "nasweb" =
       ps: with ps; [
         webio-api
@@ -7835,6 +7836,7 @@
     "myuplink"
     "nam"
     "namecheapdns"
+    "nanoleaf"
     "nasweb"
     "neato"
     "nederlandse_spoorwegen"
