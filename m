From: "elysia" <138299204+NikoPit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add NikoPit
Date: Sun, 29 Nov 2026 10:47:50 +0000
Message-ID: <594976.patch.9f374d041128@nixpkgs.nixlore.dev>
In-Reply-To: <594976@nixpkgs.nixlore.dev>
References: <594976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594976/commits/9f374d04112811f78b2da89724ac5bb48a66ed2a
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-sol)
---
 maintainers/maintainer-list.nix   | 5 +++++
 pkgs/by-name/un/untcc/package.nix | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 136bd6ef4645..4e8f62d220b9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21632,6 +21632,11 @@
     githubId = 70602908;
     github = "nikolaizombie1";
   };
+  NikoPit = {
+    name = "elysia";
+    github = "NikoPit";
+    githubId = 138299204;
+  };
   nikp123 = {
     name = "nikp123";
     email = "nikp123@e.email";
diff --git a/pkgs/by-name/un/untcc/package.nix b/pkgs/by-name/un/untcc/package.nix
index 432a2d10b95d..f6182e6519a9 100644
--- a/pkgs/by-name/un/untcc/package.nix
+++ b/pkgs/by-name/un/untcc/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/sunnyyoung/untcc";
     license = lib.licenses.mit;
     mainProgram = "untcc";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.NikoPit ];
     platforms = [ "aarch64-darwin" ];
   };
 })
