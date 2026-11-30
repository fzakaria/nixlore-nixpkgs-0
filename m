From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.auto-entities: 2.8.4 -> 2.9.0
Date: Mon, 30 Nov 2026 07:46:13 +0000
Message-ID: <595448.patch.6b702ee92e37@nixpkgs.nixlore.dev>
In-Reply-To: <595448@nixpkgs.nixlore.dev>
References: <595448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595448/commits/6b702ee92e379cb8b43dd0b0094dee66d8d8e533
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/auto-entities/package.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix
index 929d0d6fd804..0f622cb00dbf 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "auto-entities";
-  version = "2.8.4";
+  version = "2.9.0";
 
   src = fetchFromGitHub {
     owner = "Lint-Free-Technology";
     repo = "lovelace-auto-entities";
     tag = "v${version}";
-    hash = "sha256-I6Ug1TmR1zuvvE9i0g9wLUIjeGvr2lV0GdNLhkrmm0s=";
+    hash = "sha256-grurdXrwCnF+BxL2f2iQccX2BD8l2jHa+R+ZObVMofw=";
   };
 
-  npmDepsHash = "sha256-N5j5H62fvE1ZiUf+q6EWOCcxo3Lxy59upv1oD9Bqlgk=";
+  npmDepsHash = "sha256-iFlwIbEK+VYwsx47U30auN/eIwCIQAZYN6i3roPWR54=";
 
   installPhase = ''
     runHook preInstall
