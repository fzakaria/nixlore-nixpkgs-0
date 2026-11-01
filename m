From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [26.05] immich: add further vulnerabilities to knownVulnerabilities
Date: Sun, 01 Nov 2026 16:55:12 +0000
Message-ID: <581835.patch.8f841aecfcfe@nixpkgs.nixlore.dev>
In-Reply-To: <581835@nixpkgs.nixlore.dev>
References: <581835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581835/commits/8f841aecfcfe8d956d6133bf363ca044934b822d
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #581351
Closes #584415

Not-cherry-picked-because: package in master is not vulnerable
---
 pkgs/by-name/im/immich/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index f4418d40823f..17ba7f94e95c 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -314,7 +314,12 @@ stdenv.mkDerivation (finalAttrs: {
     knownVulnerabilities = [
       "Immich 2.x.x will not receive further updates. Immich 3.x.x is available in NixOS 26.11 (unstable at the time of writing)"
       "CVE-2026-59258"
+      "CVE-2026-77439"
       "CVE-2026-82272"
+      "CVE-2026-104867"
+      "CVE-2026-119328"
+      "CVE-2026-119329"
+      "CVE-2026-119330"
     ];
     platforms = lib.platforms.linux ++ lib.platforms.freebsd;
     mainProgram = "server";
