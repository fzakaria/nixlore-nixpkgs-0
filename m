From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n: mark vulnerable to CVE-2025-68613
Date: Wed, 24 Dec 2025 10:03:15 +0000
Message-ID: <473821.patch.a467cae174a0@nixpkgs.nixlore.dev>
In-Reply-To: <473821@nixpkgs.nixlore.dev>
References: <473821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473821/commits/a467cae174a0bbc104b30f8867b6cc610fac565e
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: 25.11 and unstable have a fix for the vulnerability
---
 pkgs/by-name/n8/n8n/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 2b5741d729bf..40b57dcd9b6d 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -116,5 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.sustainableUse;
     mainProgram = "n8n";
     platforms = lib.platforms.unix;
+    knownVulnerabilities = [ "CVE-2025-68613" ];
   };
 })
