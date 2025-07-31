From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] maintainers: Add Windows team
Date: Thu, 31 Jul 2025 19:51:08 +0000
Message-ID: <429938.patch.dddd80e0381f@nixpkgs.nixlore.dev>
In-Reply-To: <429938@nixpkgs.nixlore.dev>
References: <429938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429938/commits/dddd80e0381f73e2bb54210918a9f95d3afcee29
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index fd3302b291d1..d065aef2df48 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1251,6 +1251,17 @@ with lib.maintainers;
     shortName = "coqui-ai TTS";
   };
 
+  windows = {
+    members = [
+      RossSmyth
+      eveeifyeve
+      ericson2314
+      puffnfresh
+    ];
+    scope = "Maintains the windows package set";
+    shortName = "Windows";
+  };
+
   wdz = {
     members = [
       n0emis
