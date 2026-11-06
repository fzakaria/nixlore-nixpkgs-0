From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud35Packages.apps.recognize: init at 13.2.0
Date: Fri, 06 Nov 2026 16:43:48 +0000
Message-ID: <584086.patch.aeab900e93d3@nixpkgs.nixlore.dev>
In-Reply-To: <584086@nixpkgs.nixlore.dev>
References: <584086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584086/commits/aeab900e93d31687d434ac2a14933f2ff554c7b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nextcloud/recognize/blob/v13.2.0/CHANGELOG.md

Diff: https://github.com/nextcloud/recognize/compare/v12.0.0...v13.2.0
(cherry picked from commit 85f54becb1ab1e28fef2bef0501776873fa3c80b)
---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index e58bc33e66fb..e5a10cdd6754 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -32,6 +32,11 @@ let
       appHash = "sha256-1TpfDRMmJ7d5MPp0iTr/RpZHAG7LDsXof9u35O3+5Mg=";
       modelHash = "sha256-+ec7kRPyWPVTk2wgRKMOP5mdmSnpv9mZmiRicEDKD6A=";
     };
+    "35" = {
+      version = "13.2.0";
+      appHash = "sha256-xe/cizixT2W8bEwZ6oQBNo1x0T7C7DLdJRyWx+U6wKU=";
+      modelHash = "sha256-utc6hCdqb9J68r5/E216S7Ho2Sb6pEIzIHSYocy/WSY=";
+    };
   };
   currentVersionInfo =
     latestVersionForNc.${ncVersion}
