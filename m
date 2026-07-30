From: "different-error" <tundra.louse2584@eagereverest.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nordvpn: add maintainer different-error
Date: Thu, 30 Jul 2026 15:57:01 +0000
Message-ID: <547437.patch.e0aed832f796@nixpkgs.nixlore.dev>
In-Reply-To: <547437@nixpkgs.nixlore.dev>
References: <547437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547437/commits/e0aed832f7967f279742de5163c6a638496bae8b
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 6 ++++++
 pkgs/by-name/no/nordvpn/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 44e6466a4f63..5ca01cec22a1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7297,6 +7297,12 @@
     githubId = 2096594;
     email = "Dietrich@Daroch.me";
   };
+  different-error = {
+    name = "Sanfer D'Souza";
+    email = "tundra.louse2584@eagereverest.com";
+    github = "different-error";
+    githubId = 9338001;
+  };
   different-name = {
     name = "different-name";
     email = "hello@different-name.dev";
diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
index 1a20d30efb59..dd7cf6f63fad 100644
--- a/pkgs/by-name/no/nordvpn/package.nix
+++ b/pkgs/by-name/no/nordvpn/package.nix
@@ -24,6 +24,7 @@ let
       changelog = "${homepage}/releases/tag/${version}";
       license = lib.licenses.gpl3Only;
       maintainers = with lib.maintainers; [
+        different-error
         novalkun
       ];
       platforms = lib.platforms.linux;
