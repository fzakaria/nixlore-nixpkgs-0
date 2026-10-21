From: "kawayww" <kawayww@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add kawayww
Date: Wed, 21 Oct 2026 06:58:57 +0000
Message-ID: <576712.patch.beec9000a771@nixpkgs.nixlore.dev>
In-Reply-To: <576712@nixpkgs.nixlore.dev>
References: <576712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576712/commits/beec9000a771e233fe8dc0d8d0ce089067ac09c6
X-GitHub-Login: kawayww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 6 ++++++
 pkgs/by-name/to/tola/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e0522839d331..346d6af48bf4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15041,6 +15041,12 @@
     github = "katrinafyi";
     githubId = 39479354;
   };
+  kawayww = {
+    email = "kawayww@gmail.com";
+    github = "kawayww";
+    githubId = 213631983;
+    name = "kawayww";
+  };
   kaweees = {
     github = "kaweees";
     githubId = 49963287;
diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
index 507f022dde53..0d1caca3abf2 100644
--- a/pkgs/by-name/to/tola/package.nix
+++ b/pkgs/by-name/to/tola/package.nix
@@ -38,6 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/tola-rs/tola-ssg";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      kawayww
       matthiasbeyer
     ];
   };
