From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] firefox-mobile: postmarketos -> nura
Date: Fri, 30 Oct 2026 10:27:53 +0000
Message-ID: <580913.patch.f29123707c9d@nixpkgs.nixlore.dev>
In-Reply-To: <580913@nixpkgs.nixlore.dev>
References: <580913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580913/commits/f29123707c9d7aafcc8a22c4012ebc82a2ef4635
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefox-mobile/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firefox-mobile/package.nix b/pkgs/by-name/fi/firefox-mobile/package.nix
index 1136b6726a81..e191c6277a87 100644
--- a/pkgs/by-name/fi/firefox-mobile/package.nix
+++ b/pkgs/by-name/fi/firefox-mobile/package.nix
@@ -7,8 +7,8 @@
 
 let
   pkg = fetchFromGitLab {
-    domain = "gitlab.postmarketos.org";
-    owner = "postmarketOS";
+    domain = "gitlab.nura.eco";
+    owner = "nura";
     repo = "mobile-config-firefox";
     rev = "5.5.1";
     hash = "sha256-kIMeVKUI8/MdCJIkBlcYYEUnN7+ciDpKuReAeKkn8VY=";
