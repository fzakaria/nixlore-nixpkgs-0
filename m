From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.orjson: add knownVulnerabilities
Date: Fri, 11 Dec 2026 09:59:33 +0000
Message-ID: <600719.patch.73d1c3471eb2@nixpkgs.nixlore.dev>
In-Reply-To: <600719@nixpkgs.nixlore.dev>
References: <600719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600719/commits/73d1c3471eb2b412190f8d94b15a0e15f1410f32
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/
---
 pkgs/development/python-modules/orjson/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index 52c6d9d67991..66097af86366 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -84,5 +84,10 @@ buildPythonPackage (finalAttrs: {
     ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ misuzu ];
+    knownVulnerabilities = [
+      "CVE-2026-111182"
+      "CVE-2026-111186"
+      "CVE-2026-111189"
+    ];
   };
 })
