From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elasticsearch: tag with knownVulnerabililities
Date: Wed, 22 Jul 2026 21:13:48 +0000
Message-ID: <544687.patch.b170e54faa77@nixpkgs.nixlore.dev>
In-Reply-To: <544687@nixpkgs.nixlore.dev>
References: <544687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544687/commits/b170e54faa77fa54746dff88e5304396575eb408
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/544682
---
 pkgs/servers/search/elasticsearch/7.x.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/search/elasticsearch/7.x.nix b/pkgs/servers/search/elasticsearch/7.x.nix
index 54c6ece2bb53..2d87b17951be 100644
--- a/pkgs/servers/search/elasticsearch/7.x.nix
+++ b/pkgs/servers/search/elasticsearch/7.x.nix
@@ -93,5 +93,14 @@ stdenv.mkDerivation rec {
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
