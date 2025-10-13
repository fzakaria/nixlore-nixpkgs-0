From: "Vasilis Manetas" <vasilis.manetas@fh-erfurt.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add DerHalbGrieche
Date: Mon, 13 Oct 2025 11:49:59 +0000
Message-ID: <451649.patch.fedf6ea39740@nixpkgs.nixlore.dev>
In-Reply-To: <451649@nixpkgs.nixlore.dev>
References: <451649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451649/commits/fedf6ea397402276e84b156dc4bb90bc4a5ef707
X-GitHub-Login: DerHalbGrieche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 6 ++++++
 pkgs/by-name/wh/wheelwizard/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 913ad6e09d50..8ac4a26db815 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6276,6 +6276,12 @@
     githubId = 19733;
     name = "Moritz Heidkamp";
   };
+  DerHalbGrieche = {
+    email = "vasilis12.manetas@gmail.com";
+    github = "DerHalbGrieche";
+    githubId = 77843198;
+    name = "Vasilis Manetas";
+  };
   DerickEddington = {
     email = "derick.eddington@pm.me";
     github = "DerickEddington";
diff --git a/pkgs/by-name/wh/wheelwizard/package.nix b/pkgs/by-name/wh/wheelwizard/package.nix
index 432da15a993f..c006e4a5d742 100644
--- a/pkgs/by-name/wh/wheelwizard/package.nix
+++ b/pkgs/by-name/wh/wheelwizard/package.nix
@@ -76,5 +76,6 @@ buildDotnetModule rec {
     license = licenses.gpl3;
     platforms = platforms.linux;
     mainProgram = "WheelWizard";
+    maintainers = with maintainers; [ DerHalbGrieche ];
   };
 }
