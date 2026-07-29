From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elasticsearch: tag with knownVulnerabililities
Date: Wed, 29 Jul 2026 13:00:12 +0000
Message-ID: <547084.patch.593c3ee8ccdb@nixpkgs.nixlore.dev>
In-Reply-To: <547084@nixpkgs.nixlore.dev>
References: <547084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547084/commits/593c3ee8ccdb0ec738cd718cde5f18f9e6c5be65
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/544682

(cherry picked from commit b170e54faa77fa54746dff88e5304396575eb408)
---
 pkgs/servers/search/elasticsearch/7.x.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/search/elasticsearch/7.x.nix b/pkgs/servers/search/elasticsearch/7.x.nix
index 15c00f4e8794..9fce4d2d7167 100644
--- a/pkgs/servers/search/elasticsearch/7.x.nix
+++ b/pkgs/servers/search/elasticsearch/7.x.nix
@@ -94,5 +94,14 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       basvandijk
     ];
+    knownVulnerabilities = [
+      "Elasticsearch 7 is EOL since January 15 2026"
+      "CVE-2026-63144"
+      "CVE-2026-56145"
+      "CVE-2026-63263"
+      "CVE-2026-56144"
+      "CVE-2026-63140"
+      "CVE-2026-63136"
+    ];
   };
 }
