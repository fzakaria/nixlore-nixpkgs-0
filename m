From: "Oleksandr Usov" <a.s.usov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add usovalx
Date: Fri, 17 Oct 2025 20:23:38 +0000
Message-ID: <453032.patch.d1911335cc74@nixpkgs.nixlore.dev>
In-Reply-To: <453032@nixpkgs.nixlore.dev>
References: <453032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453032/commits/d1911335cc7475921fe7d46aed0f66a4747f0f4d
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 5 +++++
 pkgs/by-name/mr/mrtg/package.nix | 5 ++++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 535ef1d43934..77b2ee7f6571 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27146,6 +27146,11 @@
     githubId = 120451;
     name = "Urban Skudnik";
   };
+  usovalx = {
+    name = "Oleksandr Usov";
+    github = "usovalx";
+    githubId = 1041626;
+  };
   usrfriendly = {
     name = "Arin Lares";
     email = "arinlares@gmail.com";
diff --git a/pkgs/by-name/mr/mrtg/package.nix b/pkgs/by-name/mr/mrtg/package.nix
index 7cc2b9095fa4..c7cb5d605fba 100644
--- a/pkgs/by-name/mr/mrtg/package.nix
+++ b/pkgs/by-name/mr/mrtg/package.nix
@@ -53,7 +53,10 @@ stdenv.mkDerivation rec {
     description = "Multi Router Traffic Grapher";
     homepage = "https://oss.oetiker.ch/mrtg/";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ robberer ];
+    maintainers = with maintainers; [
+      robberer
+      usovalx
+    ];
     platforms = platforms.unix;
   };
 }
