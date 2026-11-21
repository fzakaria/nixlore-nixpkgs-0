From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clion,rider: add knownVulnerabilities; CVE-2026-111497
Date: Sat, 21 Nov 2026 05:16:03 +0000
Message-ID: <591167.patch.83c8eece6711@nixpkgs.nixlore.dev>
In-Reply-To: <591167@nixpkgs.nixlore.dev>
References: <591167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591167/commits/83c8eece67110461b59bdbdad3cac80495d7bb56
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 13a2f8bf07529b0f154d11916cb300034eca52a7)
---
 pkgs/applications/editors/jetbrains/ides/clion.nix | 4 ++++
 pkgs/applications/editors/jetbrains/ides/rider.nix | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/ides/clion.nix b/pkgs/applications/editors/jetbrains/ides/clion.nix
index bc1f773a57c7..e75c87f8da2f 100644
--- a/pkgs/applications/editors/jetbrains/ides/clion.nix
+++ b/pkgs/applications/editors/jetbrains/ides/clion.nix
@@ -83,6 +83,10 @@ in
         [ lib.sourceTypes.binaryNativeCode ]
       else
         [ lib.sourceTypes.binaryBytecode ];
+    knownVulnerabilities = [
+      # Fixed in 2026.3.0.1
+      "CVE-2026-111497; see https://github.com/NixOS/nixpkgs/issues/590447"
+    ];
   };
 }).overrideAttrs
   (attrs: {
diff --git a/pkgs/applications/editors/jetbrains/ides/rider.nix b/pkgs/applications/editors/jetbrains/ides/rider.nix
index 74c121e67f0b..ff704eae1e81 100644
--- a/pkgs/applications/editors/jetbrains/ides/rider.nix
+++ b/pkgs/applications/editors/jetbrains/ides/rider.nix
@@ -95,6 +95,10 @@ in
         [ lib.sourceTypes.binaryNativeCode ]
       else
         [ lib.sourceTypes.binaryBytecode ];
+    knownVulnerabilities = [
+      # Fixed in 2026.3.0.1
+      "CVE-2026-111497; see https://github.com/NixOS/nixpkgs/issues/590447"
+    ];
   };
 }).overrideAttrs
   (attrs: {
