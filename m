From: "Luke Elsdon" <luke.elsdon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add luke-elsdon
Date: Thu, 09 Apr 2026 20:34:18 +0000
Message-ID: <508421.patch.4617f5a9bc5e@nixpkgs.nixlore.dev>
In-Reply-To: <508421@nixpkgs.nixlore.dev>
References: <508421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508421/commits/4617f5a9bc5e79af4c0cd7bace435ddd9f1b02f3
X-GitHub-Login: Luke-Elsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 6 ++++++
 pkgs/by-name/xt/xtrkcad/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 115c78f08cf3..2e2ed810b959 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15972,6 +15972,12 @@
     githubId = 41804945;
     name = "Luke Schenk";
   };
+  luke-elsdon = {
+    email = "luke.elsdon@gmail.com";
+    github = "Luke-Elsdon";
+    githubId = 20634389;
+    name = "Luke Elsdon";
+  };
   lukebfox = {
     email = "lbentley-fox1@sheffield.ac.uk";
     github = "lukebfox";
diff --git a/pkgs/by-name/xt/xtrkcad/package.nix b/pkgs/by-name/xt/xtrkcad/package.nix
index 77540299d584..b5117f16e943 100644
--- a/pkgs/by-name/xt/xtrkcad/package.nix
+++ b/pkgs/by-name/xt/xtrkcad/package.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Model Railway CAD program ";
     mainProgram = "xtrkcad";
     license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ luke-elsdon ];
     platforms = lib.platforms.linux;
   };
 })
