From: "Martin Kontsek" <martinkontsek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winbox4: add martinkontsek as a maintainer
Date: Thu, 18 Jun 2026 20:39:33 +0000
Message-ID: <533100.patch.30159d5d5e26@nixpkgs.nixlore.dev>
In-Reply-To: <533100@nixpkgs.nixlore.dev>
References: <533100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533100/commits/30159d5d5e266cd96e754893ccb3d83efac0ac76
X-GitHub-Login: martinkontsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 6 ++++++
 pkgs/by-name/wi/winbox4/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d3c6c2386483..8a4e9c3db29c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17063,6 +17063,12 @@
     githubId = 110860;
     name = "Martin Jesper Low Madsen";
   };
+  martinkontsek = {
+    email = "martinkontsek@gmail.com";
+    github = "martinkontsek";
+    githubId = 9106867;
+    name = "Martin Kontšek";
+  };
   martinramm = {
     email = "martin-ramm@gmx.de";
     github = "MartinRamm";
diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
index 4c96bf397811..ffa5a87219b3 100644
--- a/pkgs/by-name/wi/winbox4/package.nix
+++ b/pkgs/by-name/wi/winbox4/package.nix
@@ -17,6 +17,7 @@ let
     maintainers = with lib.maintainers; [
       yrd
       savalet
+      martinkontsek
     ];
   };
   x86_64-zip = callPackage ./build-from-zip.nix {
