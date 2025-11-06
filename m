From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerdctl: add meta.knownVulnerabilities
Date: Thu, 06 Nov 2025 15:27:41 +0000
Message-ID: <459173.patch.1de06ff25269@nixpkgs.nixlore.dev>
In-Reply-To: <459173@nixpkgs.nixlore.dev>
References: <459173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459173/commits/1de06ff252694ffeb0836d6bee29c1d0e89cbea3
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nerdctl/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
index e5258f41b30e..2a8b395f52d8 100644
--- a/pkgs/by-name/ne/nerdctl/package.nix
+++ b/pkgs/by-name/ne/nerdctl/package.nix
@@ -71,5 +71,13 @@ buildGoModule rec {
       jk
     ];
     platforms = lib.platforms.linux;
+    knownVulnerabilities = [
+      "CVEs in the dependency of this version have been fixed in nerdctl version 2.2.0."
+      "CVE-2024-25621"
+      "CVE-2025-64329"
+      "CVE-2025-31133"
+      "CVE-2025-52565"
+      "CVE-2025-52881"
+    ];
   };
 }
