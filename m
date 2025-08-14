From: "Sokhibjon Orzikulov" <sakhib@orzklv.uz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] maintainers: add uzinfocom team
Date: Thu, 14 Aug 2025 15:05:11 +0000
Message-ID: <433705.patch.de2550ce84c4@nixpkgs.nixlore.dev>
In-Reply-To: <433705@nixpkgs.nixlore.dev>
References: <433705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433705/commits/de2550ce84c41996add9e6cffa3740c1c38dfb08
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 0a710c3dd49f..6cbbf8f719e1 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1252,6 +1252,16 @@ with lib.maintainers;
     shortName = "coqui-ai TTS";
   };
 
+  uzinfocom = {
+    members = [
+      orzklv
+      bahrom04
+      bemeritus
+    ];
+    scope = "Maintain Uzbek Linux state & community packages and modules.";
+    shortName = "Uzinfocom Open Source";
+  };
+
   windows = {
     members = [
       RossSmyth
