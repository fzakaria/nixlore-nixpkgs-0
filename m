From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clion,rider: add knownVulnerabilities; CVE-2026-111497
Date: Thu, 19 Nov 2026 13:09:37 +0000
Message-ID: <590462.patch.13a2f8bf0752@nixpkgs.nixlore.dev>
In-Reply-To: <590462@nixpkgs.nixlore.dev>
References: <590462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590462/commits/13a2f8bf07529b0f154d11916cb300034eca52a7
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clion/package.nix | 4 ++++
 pkgs/by-name/ri/rider/package.nix | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/by-name/cl/clion/package.nix b/pkgs/by-name/cl/clion/package.nix
index 2899c0af1753..c3955349a78d 100644
--- a/pkgs/by-name/cl/clion/package.nix
+++ b/pkgs/by-name/cl/clion/package.nix
@@ -71,6 +71,10 @@ in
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
diff --git a/pkgs/by-name/ri/rider/package.nix b/pkgs/by-name/ri/rider/package.nix
index 84e59e5efe06..7f8d66784116 100644
--- a/pkgs/by-name/ri/rider/package.nix
+++ b/pkgs/by-name/ri/rider/package.nix
@@ -89,6 +89,10 @@ in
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
