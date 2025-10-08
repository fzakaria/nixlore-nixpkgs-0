From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmodule: 5.0.1 -> 5.0.2
Date: Wed, 08 Oct 2025 20:07:06 +0000
Message-ID: <450051.patch.f7dfa10ca156@nixpkgs.nixlore.dev>
In-Reply-To: <450051@nixpkgs.nixlore.dev>
References: <450051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450051/commits/f7dfa10ca156acedb3c33f6233f116b5ed7bb1ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmodule/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmodule/package.nix b/pkgs/by-name/li/libmodule/package.nix
index dbb2505e5c18..3ffac7617bfc 100644
--- a/pkgs/by-name/li/libmodule/package.nix
+++ b/pkgs/by-name/li/libmodule/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libmodule";
-  version = "5.0.1";
+  version = "5.0.2";
 
   src = fetchFromGitHub {
     owner = "FedeDP";
     repo = "libmodule";
     rev = version;
-    sha256 = "sha256-wkRiDWO9wUyxkAeqvm99u22Jq4xnQJx6zS7Sb+R8iMg=";
+    sha256 = "sha256-93ItLKThtT9JRc+X/bRm06pugsN31HAF3qTUqqCu6nE=";
   };
 
   nativeBuildInputs = [
