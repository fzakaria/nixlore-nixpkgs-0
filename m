From: "suorcd" <github@bobot.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add suorcd
Date: Mon, 03 Aug 2026 16:56:30 +0000
Message-ID: <548875.patch.b4a4bd36477b@nixpkgs.nixlore.dev>
In-Reply-To: <548875@nixpkgs.nixlore.dev>
References: <548875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548875/commits/b4a4bd36477b2969012fc4c23ba4d6e2e3f8376d
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 6 ++++++
 pkgs/servers/http/angie/default.nix | 5 ++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ed1f2c3b5540..fc734113c310 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27582,6 +27582,12 @@
     githubId = 1939855;
     name = "Kimmo Suominen";
   };
+  suorcd = {
+    email = "fair.sand8703@fastmail.com";
+    github = "suorcd";
+    githubId = 60907848;
+    name = "suorcd";
+  };
   supa = {
     email = "supa.codes@gmail.com";
     github = "0Supa";
diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
index 34a756a2b3b7..54cfe4a72e4c 100644
--- a/pkgs/servers/http/angie/default.nix
+++ b/pkgs/servers/http/angie/default.nix
@@ -43,6 +43,9 @@ callPackage ../nginx/generic.nix args rec {
     mainProgram = "angie";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ izorkin suorcd ];
+    maintainers = with lib.maintainers; [
+      izorkin
+      suorcd
+    ];
   };
 }
