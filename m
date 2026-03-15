From: "Darragh Elliott" <me@delliott.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokapi: mark vulnerable
Date: Sun, 15 Mar 2026 17:13:30 +0000
Message-ID: <500153.patch.9de980777b6e@nixpkgs.nixlore.dev>
In-Reply-To: <500153@nixpkgs.nixlore.dev>
References: <500153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500153/commits/9de980777b6e6878459ba0797eae973aa58bd6b9
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokapi/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/go/gokapi/package.nix b/pkgs/by-name/go/gokapi/package.nix
index 0c2a3b2c8135..d8969dc6de8a 100644
--- a/pkgs/by-name/go/gokapi/package.nix
+++ b/pkgs/by-name/go/gokapi/package.nix
@@ -79,6 +79,14 @@ buildGoModule rec {
       "CVE-2026-29061"
       "CVE-2026-29084"
       "CVE-2026-28682"
+      (
+        "The following vulnerabilities have been fixed in gokapi 2.2.4 "
+        + "(which is in Nixpkgs unstable), but cannot be included in the stable "
+        + "release due to breaking changes:"
+      )
+      "CVE-2026-30955"
+      "CVE-2026-30961"
+      "CVE-2026-30943"
     ];
     mainProgram = "gokapi";
   };
