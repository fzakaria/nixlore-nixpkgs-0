From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] weblate: mark as vulnerable
Date: Tue, 19 May 2026 10:46:53 +0000
Message-ID: <521895.patch.e5357f57b210@nixpkgs.nixlore.dev>
In-Reply-To: <521895@nixpkgs.nixlore.dev>
References: <521895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521895/commits/e5357f57b210312ba9d9988a5ed7cac57fbcd4be
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/510510
Closes https://github.com/NixOS/nixpkgs/issues/494757
Closes https://github.com/NixOS/nixpkgs/issues/510512
Closes https://github.com/NixOS/nixpkgs/issues/510520
Closes https://github.com/NixOS/nixpkgs/issues/510519
Closes https://github.com/NixOS/nixpkgs/issues/510516
Closes https://github.com/NixOS/nixpkgs/issues/510517
Closes https://github.com/NixOS/nixpkgs/issues/510511
Closes https://github.com/NixOS/nixpkgs/issues/510515
Closes https://github.com/NixOS/nixpkgs/issues/510513
Closes https://github.com/NixOS/nixpkgs/issues/510509
Closes https://github.com/NixOS/nixpkgs/issues/510518
---
 pkgs/by-name/we/weblate/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 3a5a6620cd4d..44af721f6b5b 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -189,5 +189,22 @@ python.pkgs.buildPythonApplication rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ erictapen ];
     mainProgram = "weblate";
+    knownVulnerabilities = [
+      "CVE-2026-24126: 6.6 Medium https://github.com/NixOS/nixpkgs/issues/510510"
+      "CVE-2026-27457: 4.3 Medium https://github.com/NixOS/nixpkgs/issues/494757"
+      "CVE-2026-33212: 3.1 Low https://github.com/NixOS/nixpkgs/issues/510512"
+      "CVE-2026-33214: 4.3 Medium https://github.com/NixOS/nixpkgs/issues/510520"
+      "CVE-2026-33220: 6.8 Medium https://github.com/NixOS/nixpkgs/issues/510519"
+      "CVE-2026-33435: 8.1 High https://github.com/NixOS/nixpkgs/issues/510516"
+      "CVE-2026-33440: 5.0 Medium https://github.com/NixOS/nixpkgs/issues/510517"
+      "CVE-2026-34242: 7.7 High https://github.com/NixOS/nixpkgs/issues/510511"
+      "CVE-2026-34244: 5.0 Medium https://github.com/NixOS/nixpkgs/issues/510515"
+      "CVE-2026-34393: 8.8 High https://github.com/NixOS/nixpkgs/issues/510513"
+      "CVE-2026-39845: 4.1 Medium https://github.com/NixOS/nixpkgs/issues/510509"
+      "CVE-2026-40256: 5.0 Medium https://github.com/NixOS/nixpkgs/issues/510518"
+      "CVE-2026-41519: 4.2 Medium https://github.com/NixOS/nixpkgs/issues/518006"
+      "CVE-2026-44263: 4.3 Medium https://github.com/NixOS/nixpkgs/issues/518008"
+      "CVE-2026-44264: 4.3 Medium https://github.com/NixOS/nixpkgs/issues/518015"
+    ];
   };
 }
