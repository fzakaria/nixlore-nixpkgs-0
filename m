From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/licenses: add hl2_1
Date: Tue, 19 Aug 2025 22:26:17 +0000
Message-ID: <435115.patch.6eddd484c9ad@nixpkgs.nixlore.dev>
In-Reply-To: <435115@nixpkgs.nixlore.dev>
References: <435115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435115/commits/6eddd484c9ad583582cc4c135f22f20fafc392ad
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://spdx.org/licenses/Hippocratic-2.1.html
---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 7204e5e539c6..9dd853557485 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -820,6 +820,13 @@ lib.mapAttrs mkLicense (
       redistributable = true;
     };
 
+    hl2_1 = {
+      fullName = "Hippocratic License v2.1";
+      url = "https://firstdonoharm.dev/version/2/1/license/code_of_conduct.txt";
+      free = false;
+      redistributable = true;
+    };
+
     hl3 = {
       fullName = "Hippocratic License v3.0";
       url = "https://firstdonoharm.dev/version/3/0/core.txt";
