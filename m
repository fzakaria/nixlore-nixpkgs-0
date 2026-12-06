From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mani: 0.32.1 -> 0.33.0
Date: Sun, 06 Dec 2026 01:00:40 +0000
Message-ID: <598151.patch.9e5fa3903a22@nixpkgs.nixlore.dev>
In-Reply-To: <598151@nixpkgs.nixlore.dev>
References: <598151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598151/commits/9e5fa3903a228b48616962d15a7bed25321a0658
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mani/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mani/package.nix b/pkgs/by-name/ma/mani/package.nix
index 82a8b6272375..e862581b3a45 100644
--- a/pkgs/by-name/ma/mani/package.nix
+++ b/pkgs/by-name/ma/mani/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mani";
-  version = "0.32.1";
+  version = "0.33.0";
 
   src = fetchFromGitHub {
     owner = "alajmo";
     repo = "mani";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-895ofhRhsdDYcDHWZ4WZjgfG3pPQD6dY6KspO2rVwLk=";
+    sha256 = "sha256-VZvkgqqPfSxTDDFm/JmWMFBXXitHRRZ4h9833MdLxGY=";
   };
 
-  vendorHash = "sha256-EtXy+OtKRlHqNb9VqP9bI+Giv5+9yI1fj6olCcQ6xDw=";
+  vendorHash = "sha256-pOqnNT6ON08WvJcBb0AL6vVCPjUKII2fEi/cSILmdKg=";
 
   nativeBuildInputs = [
     installShellFiles
