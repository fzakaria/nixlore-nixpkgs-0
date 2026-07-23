From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headsetcontrol: 3.1.0 -> 4.0.0
Date: Thu, 23 Jul 2026 16:15:40 +0000
Message-ID: <544914.patch.9467d656c247@nixpkgs.nixlore.dev>
In-Reply-To: <544914@nixpkgs.nixlore.dev>
References: <544914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544914/commits/9467d656c2476a367936173f7995a4706d0f2f3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headsetcontrol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/headsetcontrol/package.nix b/pkgs/by-name/he/headsetcontrol/package.nix
index f638dfd74510..7ecddb92245e 100644
--- a/pkgs/by-name/he/headsetcontrol/package.nix
+++ b/pkgs/by-name/he/headsetcontrol/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "headsetcontrol";
-  version = "3.1.0";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "Sapd";
     repo = "HeadsetControl";
     rev = finalAttrs.version;
-    sha256 = "sha256-9LUqYV0MMTtlFYZCEn81kML5F46GDYWYwoKpO0UORcQ=";
+    sha256 = "sha256-3mwX6XqoW5wphBHEqDQ1LMCSCv+3OtNlE9cz4M437ME=";
   };
 
   nativeBuildInputs = [
