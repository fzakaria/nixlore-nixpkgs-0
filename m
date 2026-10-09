From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tellico: 4.2.2 -> 4.3.1
Date: Fri, 09 Oct 2026 08:28:28 +0000
Message-ID: <572053.patch.d2e54280e302@nixpkgs.nixlore.dev>
In-Reply-To: <572053@nixpkgs.nixlore.dev>
References: <572053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572053/commits/d2e54280e302290315ab150d18841f0faa81d83d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tellico/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tellico/package.nix b/pkgs/by-name/te/tellico/package.nix
index 7f086a002c17..482a5a9515af 100644
--- a/pkgs/by-name/te/tellico/package.nix
+++ b/pkgs/by-name/te/tellico/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tellico";
-  version = "4.2.2";
+  version = "4.3.1";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "office";
     repo = "tellico";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6V5eM6XU2P5GJRkW2oNtUcDZH+4Wlsz+bivrsqWOw4M=";
+    hash = "sha256-JpDCmjVOjxgvynr+iUQZ6XeuSJWl0ihXMoHHhAHfCQY=";
   };
 
   nativeBuildInputs = [
