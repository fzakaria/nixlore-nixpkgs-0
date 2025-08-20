From: "Shakhzod Kudratov" <shakhzodkudratov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add shakhzodkudratov
Date: Wed, 20 Aug 2025 11:12:58 +0000
Message-ID: <435230.patch.f9b5c0967a97@nixpkgs.nixlore.dev>
In-Reply-To: <435230@nixpkgs.nixlore.dev>
References: <435230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435230/commits/f9b5c0967a971451b5c42bf670214f0d574d8b55
X-GitHub-Login: aeshakhzod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 maintainers/team-list.nix       | 1 +
 2 files changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b1cae7ea481a..01ef064c98ce 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23228,6 +23228,14 @@
     githubId = 1588288;
     name = "Shahrukh Khan";
   };
+  shakhzodkudratov = {
+    github = "shakhzodkudratov";
+    githubId = 37299109;
+    name = "Shakhzod Kudratov";
+    keys = [
+      { fingerprint = "5A1E 1590 CA20 1638 ECCF  834F D98C 2DC5 9CFA 95D4"; }
+    ];
+  };
   shamilton = {
     email = "sgn.hamilton@protonmail.com";
     github = "SCOTT-HAMILTON";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 6cbbf8f719e1..62884bd1b246 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1257,6 +1257,7 @@ with lib.maintainers;
       orzklv
       bahrom04
       bemeritus
+      shakhzodkudratov
     ];
     scope = "Maintain Uzbek Linux state & community packages and modules.";
     shortName = "Uzinfocom Open Source";
